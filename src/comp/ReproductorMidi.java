package comp;

import java.util.concurrent.atomic.AtomicBoolean;
import javax.sound.midi.*;

/** One cancellable worker owns its MIDI device from opening through final cleanup. */
public final class ReproductorMidi implements AutoCloseable {
    interface Salida extends AutoCloseable {
        void iniciarNota(int nota);
        void terminarNota(int nota);
        void apagar();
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
    }

    static final class SalidaJavaSound implements Salida {
        private final Synthesizer sintetizador;
        private final MidiChannel canal;

        SalidaJavaSound() throws MidiUnavailableException {
            sintetizador = MidiSystem.getSynthesizer();
            try {
                sintetizador.open();
                MidiChannel[] canales = sintetizador.getChannels();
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
        public void apagar() { canal.allSoundOff(); }
        public void close() {
            try { canal.allSoundOff(); }
            finally { sintetizador.close(); }
        }
    }
}
