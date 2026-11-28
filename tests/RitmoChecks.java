package comp;

import java.io.StringReader;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;

/** Language -> C3D -> runtime/ASM tests, including optimizer equivalence. */
public class RitmoChecks {
    record Evento(int nota, int ms) {}
    private static void check(boolean value, String message) { MidiChecks.check(value, message); }
    private static List<Evento> eventos(ProgramaMusical p) throws Exception {
        List<Evento> result = new ArrayList<>();
        p.ejecutar(new ProgramaMusical.Eventos() {
            public void tocar(int n, int ms) { result.add(new Evento(n, ms)); }
            public void silencio(int ms) { result.add(new Evento(-1, ms)); }
        }, () -> false);
        return result;
    }
    private static sintax compilar(String body) throws Exception {
        return MidiChecks.compilar("seccion: Ritmo { " + body + " } fin");
    }
    private static List<Evento> equivalentes(sintax p) throws Exception {
        List<Evento> raw = eventos(ProgramaMusical.desde(p));
        p.genC3D.optimizar();
        List<Cuarteto> optimized = new ArrayList<>(p.genC3D.cuadruplosOptimizados);
        p.genC3D.cuadruplos.clear(); p.genC3D.cuadruplos.addAll(optimized);
        check(raw.equals(eventos(ProgramaMusical.desde(p))), "Raw/optimized rhythm differs");
        return raw;
    }
    private static void semanticError(String body) throws Exception {
        sintax p = new sintax(new LexerCup(new StringReader("seccion: Error { " + body + " } fin")));
        try { p.parse(); } catch (Exception ignored) {}
        check(!p.getErroresSemanticos().isEmpty(), "Expected semantic error: " + body);
    }
    private static void runtimeError(sintax p) throws Exception {
        try { eventos(ProgramaMusical.desde(p)); throw new AssertionError("Expected runtime validation"); }
        catch (IllegalArgumentException expected) { }
        p.genC3D.optimizar();
        List<Cuarteto> optimized = new ArrayList<>(p.genC3D.cuadruplosOptimizados);
        p.genC3D.cuadruplos.clear(); p.genC3D.cuadruplos.addAll(optimized);
        try { eventos(ProgramaMusical.desde(p)); throw new AssertionError("Expected optimized validation"); }
        catch (IllegalArgumentException expected) { }
    }
    private static void asm(sintax p, Path file) {
        p.genC3D.optimizar();
        new GeneradorASM().generarArchivo(p.genC3D.cuadruplosOptimizados, file.toString());
    }

    public static void main(String[] args) throws Exception {
        Path output = Path.of(".validation/ritmo"); Files.createDirectories(output);
        sintax demo = MidiChecks.compilar(Files.readString(Path.of("RitmoDemo.ns")));
        List<Evento> demoEvents = equivalentes(demo);
        List<Evento> expected = new ArrayList<>();
        for (int ms : new int[]{125, 250, 500, 1000}) { expected.add(new Evento(62, ms)); expected.add(new Evento(-1, ms)); }
        expected.addAll(List.of(new Evento(62, 250), new Evento(-1, 250)));
        for (int ms : new int[]{2000, 1000, 500, 250, 125, 1000}) expected.add(new Evento(62, ms));
        expected.add(new Evento(-1, 500));
        check(demoEvents.equals(expected), "Demo duration order: " + demoEvents);
        asm(demo, output.resolve("demo.asm"));
        String assembly = Files.readString(output.resolve("demo.asm"));
        check(assembly.contains("MUL BX") && assembly.contains("MOV CX, DX") && assembly.contains("MOV DX, AX"), "32-bit BIOS interval");
        check(assembly.contains("JNC __NS21_WAIT_OK") && assembly.contains("ERROR_BIOS"), "BIOS error handling");
        check(assembly.contains("DIV WORD PTR __NS21_BPM"), "Runtime BPM conversion");
        check(assembly.contains("MOV AX, 125") && assembly.contains("MOV AX, 1000"), "Explicit ASM milliseconds");

        sintax control = compilar("""
            definir bpm = 120;
            repetir 2 veces {
                tempo bpm;
                repetir 2 veces { tocar(do4, negra); silencio(semicorchea); }
                bpm = bpm + 120;
            }
            si_ (false) { tempo 60; } sino { tempo 240; }
            tocar(re4, negra);
            """);
        check(equivalentes(control).equals(List.of(new Evento(60, 500), new Evento(-1, 125),
            new Evento(60, 500), new Evento(-1, 125), new Evento(60, 250), new Evento(-1, 63),
            new Evento(60, 250), new Evento(-1, 63), new Evento(62, 250))), "Tempo in loops/branches");
        asm(control, output.resolve("control.asm"));
        check(equivalentes(compilar("""
            tempo 120;
            definir i = 0;
            mientras (i < 4) {
                i = i + 1;
                si_ (i == 2) { continuar; }
                si_ (i == 4) { romper; }
                segun (i) { caso 1: { tocar(do4, 125); } defecto: { silencio(500); } }
            }
            """)).equals(List.of(new Evento(60, 125), new Evento(-1, 500))), "while/switch/break/continue rhythm");
        check(equivalentes(compilar("tempo 60; tocar(do4); silencio; tocar(do4, negra);"))
            .equals(List.of(new Evento(60, 250), new Evento(-1, 250), new Evento(60, 1000))), "Legacy duration independent of BPM");
        check(equivalentes(compilar("definir negra = 125; tocar(do4, negra); definir figura = blanca; tocar(re4, figura);"))
            .equals(List.of(new Evento(60, 125), new Evento(62, 1000))), "Contextual figures preserve identifiers");
        check(equivalentes(compilar("tocar(do4, 100 + 25); silencio(1000 - 500); tempo 237; tocar(re4, negra);"))
            .equals(List.of(new Evento(60, 125), new Evento(-1, 500), new Evento(62, 253))), "Duration expression and rounding");
        check(equivalentes(compilar("tempo adagio; tocar(do4, negra); tempo andante; tocar(do4, negra); tempo allegro; tocar(do4, negra);"))
            .equals(List.of(new Evento(60, 1000), new Evento(60, 667), new Evento(60, 500))), "Legacy tempo presets");
        for (String bad : new String[]{"0", "30001", "999999999999999999999999", "125.5", "true", "\"negra\"", "do4"}) {
            semanticError("tocar(do4, " + bad + ");"); semanticError("silencio(" + bad + ");");
        }
        for (String bad : new String[]{"0", "19", "401", "99999999999999999999", "120.5"}) semanticError("tempo " + bad + ";");
        semanticError("definir bpm = true; tempo bpm;");
        semanticError("definir ms = \"500\"; tocar(do4, ms);");
        semanticError("tocar(\"do4\", 125);");
        semanticError("tocar(do4, desconocida);");
        runtimeError(compilar("definir ms = 0; tocar(do4, ms);"));
        runtimeError(compilar("definir ms = 0 - 1; silencio(ms);"));
        runtimeError(compilar("definir bpm = 401; tempo bpm;"));
        runtimeError(compilar("si_ (false) { definir ms = 500; } tocar(do4, ms);"));
        runtimeError(compilar("si_ (false) { definir figura = negra; } tocar(do4, figura);"));
        check(equivalentes(compilar("tempo 20; tocar(do4, redonda); tempo 400; silencio(semicorchea); tocar(do4, 1); silencio(30000);"))
            .equals(List.of(new Evento(60, 12000), new Evento(-1, 38), new Evento(60, 1), new Evento(-1, 30000))), "Bounds and rounding");
        sintax collision = compilar("definir __NS21_BPM = 120; tempo __NS21_BPM; tocar(do4, negra);");
        asm(collision, output.resolve("collision.asm"));
        check(Files.readString(output.resolve("collision.asm")).contains("__NS21_1_BPM DW 120"), "Runtime namespace collision");

        sintax song = MidiChecks.compilar(Files.readString(Path.of("tests/fixtures/megalovania-2.1.ns")));
        List<Evento> songEvents = equivalentes(song);
        int[] lengths = {125, 125, 250, 375, 250, 250, 250, 125, 125, 125};
        List<Evento> expectedSong = new ArrayList<>();
        for (int bass : new int[]{62, 60, 59, 58}) {
            int[] pitches = {bass, bass, 74, 69, 68, 67, 65, 62, 65, 67};
            for (int i = 0; i < pitches.length; i++) expectedSong.add(new Evento(pitches[i], lengths[i]));
        }
        expectedSong.add(new Evento(-1, 500));
        check(songEvents.equals(expectedSong), "Megalovania 2.1 order and rhythm");
        check(songEvents.stream().mapToInt(Evento::ms).sum() == 8500, "Megalovania total duration");
        asm(song, output.resolve("megalovania.asm"));

        MidiChecks.SalidaPrueba salida = new MidiChecks.SalidaPrueba();
        try (ReproductorMidi player = new ReproductorMidi(() -> salida)) {
            MidiChecks.ObservadorPrueba stopped = new MidiChecks.ObservadorPrueba();
            player.reproducir(ProgramaMusical.desde(compilar("tocar(do4, 30000);")), stopped);
            check(salida.nota.await(1, TimeUnit.SECONDS), "Long note start");
            long start = System.nanoTime(); player.detener(); stopped.esperar();
            check(TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - start) < 250, "Long-note cancellation latency");
            check(salida.cerrada && salida.apagada && stopped.detenido, "No sustained notes on Stop");
        }
        System.out.println("RITMO OK: 125/250/500/1000 ms, rests, five figures, BPM, bounds, control flow, optimizer, ASM and long-note Stop.");
    }
}
