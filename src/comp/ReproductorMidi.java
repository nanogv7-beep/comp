package comp;

import java.util.concurrent.atomic.AtomicBoolean;
import javax.sound.midi.*;

/** One cancellable worker owns its MIDI device from opening through final cleanup. */
public final class ReproductorMidi implements AutoCloseable {
    interface Salida extends AutoCloseable {
        void iniciarNota(int nota);
        void terminarNota(int nota);
        void apagar();
        default void iniciarNota(int canal, int nota) { iniciarNota(nota); }
        default void terminarNota(int canal, int nota) { terminarNota(nota); }
        default void instrumento(int canal, int programa) { }
        default void controlador(int canal, int control, int valor) {
            if (control == 120 || control == 123) apagar();
        }
        default Receiver receptor() {
            Salida salida = this;
            return new Receiver() {
                public void send(MidiMessage mensaje, long timeStamp) {
                    if (!(mensaje instanceof ShortMessage m)) return;
                    switch (m.getCommand()) {
                        case ShortMessage.NOTE_ON:
                            if (m.getData2() > 0) salida.iniciarNota(m.getChannel(), m.getData1());
                            else salida.terminarNota(m.getChannel(), m.getData1());
                            break;
                        case ShortMessage.NOTE_OFF: salida.terminarNota(m.getChannel(), m.getData1()); break;
                        case ShortMessage.PROGRAM_CHANGE: salida.instrumento(m.getChannel(), m.getData1()); break;
                        case ShortMessage.CONTROL_CHANGE: salida.controlador(m.getChannel(), m.getData1(), m.getData2()); break;
                    }
                }
                public void close() { }
            };
        }
        @Override void close();
    }
    @FunctionalInterface interface FabricaSalida { Salida abrir() throws Exception; }
    public interface Observador {
        default void iniciado() { }
        default String leer(String mensaje) throws Exception {
            throw new IllegalStateException("Se necesita una entrada con leer().");
        }
        void terminado(boolean detenido, Exception error);
    }

    private final FabricaSalida fabrica;
    private volatile Sesion actual;
    private boolean cerrado;

    public ReproductorMidi() { this(SalidaJavaSound::new); }
    ReproductorMidi(FabricaSalida fabrica) { this.fabrica = fabrica; }

    public synchronized boolean reproducir(ProgramaMusical programa, Observador observador) {
        if (cerrado || actual != null) return false;
        Sesion sesion = new Sesion(programa, observador);
        actual = sesion;
        sesion.hilo.start();
        return true;
    }

    public boolean estaReproduciendo() { return actual != null; }

    /** No waiting or device closing on the caller/EDT. Silence is immediate; cleanup runs on the worker. */
    public void detener() {
        Sesion sesion = actual;
        if (sesion == null) return;
        try {
            synchronized (sesion) {
                sesion.cancelado.set(true);
                if (sesion.salida != null) sesion.salida.apagar();
            }
        } finally { sesion.hilo.interrupt(); }
    }

    @Override public synchronized void close() {
        cerrado = true;
        detener();
    }

    private final class Sesion implements Runnable {
        final AtomicBoolean cancelado = new AtomicBoolean();
        final ProgramaMusical programa;
        final Observador observador;
        final Thread hilo;
        Salida salida;

        Sesion(ProgramaMusical programa, Observador observador) {
            this.programa = programa;
            this.observador = observador;
            hilo = new Thread(this, "NotaScript-MIDI");
            hilo.setDaemon(true);
        }

        @Override public void run() {
            Exception error = null;
            try {
                if (cancelado.get()) throw new InterruptedException();
                try (Salida dispositivo = fabrica.abrir()) {
                    try {
                        synchronized (this) {
                            if (cancelado.get()) throw new InterruptedException();
                            salida = dispositivo;
                        }
                        if (programa.usaSecuenciador()) {
                            reproducirPartitura(dispositivo);
                        } else {
                            reproducirFlujo(dispositivo);
                        }
                    } finally { synchronized (this) { salida = null; } }
                }
            } catch (InterruptedException ex) {
                cancelado.set(true);
                Thread.currentThread().interrupt();
            } catch (Exception ex) {
                if (!cancelado.get()) error = ex;
            } finally {
                synchronized (ReproductorMidi.this) { if (actual == this) actual = null; }
                observador.terminado(cancelado.get(), error);
            }
        }


        private void reproducirFlujo(Salida dispositivo) throws Exception {
            observador.iniciado();
            programa.ejecutar(new ProgramaMusical.Eventos() {
                public void tocar(int nota, int ms) throws InterruptedException {
                    synchronized (Sesion.this) {
                        if (cancelado.get()) throw new InterruptedException();
                        dispositivo.iniciarNota(nota);
                    }
                    try { Thread.sleep(ms); }
                    finally {
                        synchronized (Sesion.this) {
                            dispositivo.terminarNota(nota);
                            dispositivo.apagar();
                        }
                    }
                }
                public void silencio(int ms) throws InterruptedException {
                    synchronized (Sesion.this) { dispositivo.apagar(); }
                    Thread.sleep(ms);
                }
                public String leer(String mensaje) throws Exception { return observador.leer(mensaje); }
            }, cancelado::get);
        }

        private void reproducirPartitura(Salida dispositivo) throws Exception {
            PartituraMidi partitura = programa.planificar(new ProgramaMusical.Eventos() {
                public void tocar(int n, int ms) { }
                public void silencio(int ms) { }
                public String leer(String mensaje) throws Exception { return observador.leer(mensaje); }
            }, cancelado::get);
            if (cancelado.get()) throw new InterruptedException();
            // Explicitly disconnected: never auto-connect to a hardware MIDI port.
            try (Sequencer sequencer = MidiSystem.getSequencer(false)) {
                if (sequencer == null) throw new MidiUnavailableException("No hay secuenciador MIDI interno disponible.");
                sequencer.open();
                try (Receiver destino = dispositivo.receptor(); Transmitter transmisor = sequencer.getTransmitter()) {
                    transmisor.setReceiver(new Receiver() {
                        public void send(MidiMessage mensaje, long instante) {
                            synchronized (Sesion.this) {
                                if (!cancelado.get()) destino.send(mensaje, instante);
                            }
                        }
                        public void close() { }
                    });
                    sequencer.setSequence(partitura.secuencia());
                    if (cancelado.get()) throw new InterruptedException();
                    observador.iniciado();
                    try {
                        sequencer.start();
                        while (sequencer.isRunning()) {
                            if (cancelado.get()) throw new InterruptedException();
                            Thread.sleep(10);
                        }
                    } finally {
                        sequencer.stop();
                        synchronized (this) { dispositivo.apagar(); }
                    }
                }
            }
        }
    }

    static final class SalidaJavaSound implements Salida {
        private final Synthesizer sintetizador;
        private final MidiChannel canal;
        private final MidiChannel[] canales;

        SalidaJavaSound() throws MidiUnavailableException {
            sintetizador = MidiSystem.getSynthesizer();
            try {
                sintetizador.open();
                canales = sintetizador.getChannels();
                if (canales.length == 0 || canales[0] == null)
                    throw new MidiUnavailableException("El sintetizador no tiene un canal melódico.");
                canal = canales[0];
                canal.programChange(80); // General MIDI Lead 1 (square): keeps the PC Speaker character.
                canal.controlChange(7, 96);
            } catch (MidiUnavailableException | RuntimeException ex) {
                sintetizador.close();
                throw ex;
            }
        }
        public void iniciarNota(int nota) { canal.noteOn(nota, 90); }
        public void terminarNota(int nota) { canal.noteOff(nota); }
        public void iniciarNota(int c, int nota) { canales[c].noteOn(nota, 90); }
        public void terminarNota(int c, int nota) { canales[c].noteOff(nota); }
        public void instrumento(int c, int programa) { canales[c].programChange(programa); }
        public void controlador(int c, int control, int valor) { canales[c].controlChange(control, valor); }
        public void apagar() {
            for (MidiChannel c : canales) if (c != null) {
                c.controlChange(64, 0);
                c.allNotesOff();
                c.allSoundOff();
            }
        }
        public void close() {
            try { apagar(); }
            finally { sintetizador.close(); }
        }
    }
}
