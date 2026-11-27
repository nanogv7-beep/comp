package comp;

import java.io.StringReader;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;

public class MidiChecks {
    static void check(boolean ok, String message) { if (!ok) throw new AssertionError(message); }
    static sintax compilar(String source) throws Exception {
        Lexer lexer = new Lexer(new StringReader(source));
        while (true) {
            TokenAlmacen t = lexer.nextToken();
            check(t.getType() != Tokens.ERROR, t.toString());
            if (t.getType() == Tokens.EOF) break;
        }
        sintax parser = new sintax(new LexerCup(new StringReader(source)));
        parser.parse();
        check(parser.getErrores().isEmpty(), parser.getErrores().toString());
        check(parser.getErroresSemanticos().isEmpty(), parser.getErroresSemanticos().toString());
        return parser;
    }
    static ProgramaMusical programa(String body) throws Exception {
        return ProgramaMusical.desde(compilar("seccion: Prueba { " + body + " } fin"));
    }
    static List<Integer> notas(ProgramaMusical p) throws Exception {
        List<Integer> eventos = new ArrayList<>();
        p.ejecutar(new ProgramaMusical.Eventos() {
            public void tocar(int nota, int ms) { check(ms == 250, "note duration"); eventos.add(nota); }
            public void silencio(int ms) { check(ms == 250, "rest duration"); eventos.add(-1); }
            public String leer(String prompt) { return "2"; }
        }, () -> false);
        return eventos;
    }

    static final class SalidaPrueba implements ReproductorMidi.Salida {
        final CountDownLatch nota = new CountDownLatch(1);
        final List<Integer> notas = new CopyOnWriteArrayList<>();
        volatile boolean cerrada;
        volatile boolean apagada;
        public void iniciarNota(int n) {
            check(!javax.swing.SwingUtilities.isEventDispatchThread(), "note playback on EDT");
            check(!cerrada, "note after close"); notas.add(n); nota.countDown();
        }
        public void terminarNota(int n) { check(!cerrada, "noteOff after close"); }
        public void apagar() { apagada = true; }
        public void close() {
            check(!javax.swing.SwingUtilities.isEventDispatchThread(), "device close on EDT");
            cerrada = true;
        }
    }
    static final class ObservadorPrueba implements ReproductorMidi.Observador {
        final CountDownLatch fin = new CountDownLatch(1);
        volatile Exception error;
        volatile boolean detenido;
        public void terminado(boolean detenido, Exception error) { this.detenido = detenido; this.error = error; fin.countDown(); }
        void esperar() throws Exception { check(fin.await(2, TimeUnit.SECONDS), "worker did not finish promptly"); }
    }

    public static void main(String[] args) throws Exception {
        sintax parser = compilar(Files.readString(Path.of("tests/fixtures/megalovania-2.0.ns")));
        ProgramaMusical megalo = ProgramaMusical.desde(parser);
        List<Integer> esperado = new ArrayList<>();
        for (int bajo : new int[]{62, 60, 59, 58})
            esperado.addAll(List.of(bajo, bajo, 74, 69, 68, 67, 65, 62, 65, 67));
        esperado.add(-1);
        check(notas(megalo).equals(esperado), "Megalovania note order");
        parser.genC3D.cuadruplos.clear();
        check(notas(megalo).equals(esperado), "immutable C3D snapshot");
        check(notas(programa("""
            definir i = 0;
            mientras (i < 5) {
                i = i + 1;
                si_ (i == 2) { continuar; }
                si_ (i == 5) { romper; }
                si_ (i == 3) { silencio; } sino { tocar(do4); }
            }
            repetir 2 veces {
                si_ (true yy !false) { tocar(re4); } sino { tocar(mi4); }
            }
            segun (2) { caso 1: { tocar(fa4); } caso 2: { tocar(sol4); } defecto: { tocar(la4); } }
            """)).equals(List.of(60, -1, 60, 62, 62, 67)), "while/repeat/if/switch/break/continue");
        check(notas(programa("repetir 2 veces { repetir 3 veces { tocar(do#4); } }"))
            .equals(Collections.nCopies(6, 61)), "nested repeat and sharp");
        check(notas(programa("definir n = nota SIb octava 3 tiempo 1/8; tocar(n); tocar(LAb4); silencio;"))
            .equals(List.of(58, 68, -1)), "flat, octave and fixed written duration");
        check(notas(programa("definir n = leer(\"numero\"); si_ (n == 2) { tocar(la4); } sino { tocar(do4); }"))
            .equals(List.of(69)), "input-driven branch");
        check(notas(programa("definir x = 9 / 2; si_ (x == 4) { tocar(do4); } definir y = 0 - 1; si_ (y < 0) { tocar(re4); }"))
            .equals(List.of(60, 62)), "8086 integer division and signed comparison");
        check(notas(programa("tocar(0); tocar(39); silencio;" )).equals(List.of(-1)), "8086 low-frequency skip");

        ProgramaMusical larga = programa("repetir 32000 veces { tocar(do4); }");
        List<SalidaPrueba> salidas = new CopyOnWriteArrayList<>();
        ReproductorMidi player = new ReproductorMidi(() -> { SalidaPrueba s = new SalidaPrueba(); salidas.add(s); return s; });
        ObservadorPrueba observado = new ObservadorPrueba();
        check(player.reproducir(larga, observado), "start");
        while (salidas.isEmpty()) Thread.sleep(1);
        SalidaPrueba salida = salidas.get(0);
        check(salida.nota.await(1, TimeUnit.SECONDS), "first note");
        check(!player.reproducir(larga, new ObservadorPrueba()), "duplicate play");
        long inicio = System.nanoTime();
        player.detener();
        observado.esperar();
        check(TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - inicio) < 250, "Stop latency");
        check(salida.apagada && salida.cerrada && observado.detenido && observado.error == null, "cancel cleanup");
        check(!player.estaReproduciendo(), "state after cancel");
        ObservadorPrueba silencio = new ObservadorPrueba();
        check(player.reproducir(programa("repetir 32000 veces { silencio; }"), silencio), "restart");
        player.detener(); silencio.esperar();
        ObservadorPrueba bucle = new ObservadorPrueba();
        check(player.reproducir(programa("mientras (true) { }"), bucle), "silent infinite loop");
        Thread.sleep(25); player.detener(); bucle.esperar();
        check(bucle.detenido, "silent loop cancellation");
        ObservadorPrueba fallo = new ObservadorPrueba();
        check(player.reproducir(programa("definir x = 1 / 0; tocar(do4);"), fallo), "runtime failure start");
        fallo.esperar();
        check(fallo.error instanceof ArithmeticException && salidas.get(salidas.size() - 1).cerrada, "error cleanup");
        player.close();
        check(!player.reproducir(larga, new ObservadorPrueba()), "closed player");

        CountDownLatch abriendo = new CountDownLatch(1), permitir = new CountDownLatch(1);
        SalidaPrueba tardia = new SalidaPrueba();
        ReproductorMidi lento = new ReproductorMidi(() -> {
            abriendo.countDown();
            // Simulate a MIDI driver whose open() does not honor interruption.
            while (permitir.getCount() != 0) { try { permitir.await(); } catch (InterruptedException ignored) { } }
            return tardia;
        });
        ObservadorPrueba cancelada = new ObservadorPrueba();
        lento.reproducir(larga, cancelada);
        check(abriendo.await(1, TimeUnit.SECONDS), "opening");
        lento.detener(); permitir.countDown(); cancelada.esperar();
        check(tardia.cerrada && tardia.notas.isEmpty(), "stop during open must prevent late notes");
        lento.close();
        ReproductorMidi noDisponible = new ReproductorMidi(() -> { throw new javax.sound.midi.MidiUnavailableException("test"); });
        ObservadorPrueba indisponible = new ObservadorPrueba();
        noDisponible.reproducir(megalo, indisponible); indisponible.esperar();
        check(indisponible.error instanceof javax.sound.midi.MidiUnavailableException, "device failure reported");
        noDisponible.close();
        SalidaPrueba alCerrar = new SalidaPrueba();
        ReproductorMidi cerrar = new ReproductorMidi(() -> alCerrar);
        ObservadorPrueba cerrado = new ObservadorPrueba();
        cerrar.reproducir(larga, cerrado);
        check(alCerrar.nota.await(1, TimeUnit.SECONDS), "close while sounding");
        cerrar.close(); cerrado.esperar();
        check(alCerrar.cerrada && alCerrar.apagada && cerrado.detenido, "shutdown cleanup");

        // Existing compiler behavior: continuar in repetir jumps before the counter decrement.
        // Preserve the emitted C3D and verify that even this silent loop stays cancellable.
        ReproductorMidi heredado = new ReproductorMidi(SalidaPrueba::new);
        ObservadorPrueba repetirContinuar = new ObservadorPrueba();
        heredado.reproducir(programa("repetir 2 veces { continuar; }"), repetirContinuar);
        check(!repetirContinuar.fin.await(30, TimeUnit.MILLISECONDS), "Unexpected change to original repeat/continue control flow");
        heredado.detener(); repetirContinuar.esperar(); heredado.close();
        System.out.println("MIDI OK: 40 ordered notes; control flow, input, duration, cancel, restart, errors and device cleanup.");
    }
}
