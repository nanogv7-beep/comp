package comp;

import java.io.StringReader;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import javax.sound.midi.*;

public class MultipistaChecks {
    static void check(boolean ok, String message) { MidiChecks.check(ok, message); }
    static ProgramaMusical compilar(String body) throws Exception { return ProgramaMusical.desde(MidiChecks.compilar("seccion: Concierto { " + body + " } fin")); }
    static PartituraMidi plan(ProgramaMusical p) throws Exception {
        return p.planificar(new ProgramaMusical.Eventos() {
            public void tocar(int n, int ms) { }
            public void silencio(int ms) { }
            public String leer(String texto) { return "2"; }
        }, () -> false);
    }
    static List<PartituraMidi.EventoMusical> voces(PartituraMidi p, String nombre) {
        return p.eventos().stream().filter(e -> e.pista().equals(nombre) && e.nota() >= 0).toList();
    }
    static void errorSemantico(String body) throws Exception {
        sintax p = new sintax(new LexerCup(new StringReader("seccion: Error { " + body + " } fin")));
        try { p.parse(); } catch (Exception ignored) { }
        check(!p.getErroresSemanticos().isEmpty(), "Expected semantic diagnostic: " + body);
    }
    static String pistas(int n) {
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < n; i++) s.append("pista voz").append(i).append(" instrumento piano { tocar(do4, 125); } ");
        return s.toString();
    }
    static final class SalidaAuditable implements ReproductorMidi.Salida {
        record Nota(int canal, int nota, long tiempo) {}
        final List<Nota> on = new CopyOnWriteArrayList<>();
        final List<Nota> off = new CopyOnWriteArrayList<>();
        final Map<Integer,Integer> programas = new ConcurrentHashMap<>();
        final Set<String> sonando = ConcurrentHashMap.newKeySet();
        final CountDownLatch primera = new CountDownLatch(1);
        volatile boolean cerrada;
        public void iniciarNota(int n) { iniciarNota(0, n); }
        public void terminarNota(int n) { terminarNota(0, n); }
        public void iniciarNota(int c, int n) {
            check(!cerrada, "note after close");
            sonando.add(c + ":" + n); on.add(new Nota(c, n, System.nanoTime())); primera.countDown();
        }
        public void terminarNota(int c, int n) { sonando.remove(c + ":" + n); off.add(new Nota(c, n, System.nanoTime())); }
        public void instrumento(int c, int p) { programas.put(c,p); }
        public void controlador(int c, int control, int valor) {
            if (control == 120 || control == 123) sonando.removeIf(n -> n.startsWith(c + ":"));
        }
        public void apagar() { sonando.clear(); }
        public void close() { apagar(); cerrada = true; }
    }

    public static void main(String[] args) throws Exception {
        ProgramaMusical two = compilar("""
            tempo 120;
            pista melodia instrumento piano { tocar(DO5, negra); tocar(MI5, negra); }
            pista bajo instrumento bajo_electrico { silencio(250); tocar(DO2, blanca); }
            """);
        PartituraMidi p = plan(two);
        check(p.pistas().size() == 2 && p.duracionMs() == 1250, "Parallel timelines, not concatenation");
        check(voces(p,"melodia").get(0).inicioMs() == 0 && voces(p,"bajo").get(0).inicioMs() == 250, "Independent silence");
        check(p.pistas().get(0).canal() != p.pistas().get(1).canal(), "Track/channel separation");
        check(p.pistas().get(0).instrumento() == 0 && p.pistas().get(1).instrumento() == 33, "Zero-based GM programs");
        Sequence sequence = p.secuencia();
        check(sequence.getTracks().length == 3 && sequence.getTickLength() == 1250 && sequence.getMicrosecondLength() == 1250000, "Conductor + tracks/timing");

        PartituraMidi demo = plan(ProgramaMusical.desde(MidiChecks.compilar(Files.readString(Path.of("MultipistaDemo.ns")))));
        check(demo.pistas().size() == 3 && demo.duracionMs() == 4250, "Three-track demo, local counters");
        check(demo.pistas().stream().map(PartituraMidi.Pista::instrumento).toList().equals(List.of(0,33,48)), "Three instruments");
        check(voces(demo,"armonia").stream().filter(e -> e.inicioMs() == 0 && e.duracionMs() == 1000).count() == 3, "Three-note chord simultaneous");

        PartituraMidi chord = plan(compilar("acorde(DO4, MI4, SOL4, SI4, blanca); acorde(DO4, DO4, MI4, 125);"));
        check(chord.pistas().size() == 1 && chord.pistas().get(0).nombre().equals("<predeterminada>"), "Implicit default track");
        check(chord.eventos().stream().filter(e -> e.inicioMs() == 0).count() == 4, "Four-voice chord");
        check(chord.eventos().stream().filter(e -> e.inicioMs() == 1000).count() == 2, "Duplicate key unisons collapse safely");
        Track notesTrack = chord.secuencia().getTracks()[1];
        List<Integer> atBoundary = new ArrayList<>();
        for (int i = 0; i < notesTrack.size(); i++) {
            MidiEvent e = notesTrack.get(i);
            if (e.getTick() == 1000 && e.getMessage() instanceof ShortMessage m) atBoundary.add(m.getCommand());
        }
        check(atBoundary.equals(List.of(128,128,128,128,144,144)), "noteOff precedes retrigger at the same tick");

        PartituraMidi isolation = plan(compilar("""
            tempo 120;
            definir raiz = nota DO octava 4;
            pista primera instrumento piano {
                definir i = 0;
                raiz = nota RE octava 4;
                mientras (i < 3) { i = i + 1; si_ (i == 2) { continuar; } tocar(raiz, negra); }
            }
            pista segunda instrumento guitarra {
                definir i = 0;
                tempo 240;
                repetir 2 veces { tocar(raiz, negra); i = i + 1; }
            }
            """));
        check(voces(isolation,"primera").stream().allMatch(e -> e.nota() == 62 && e.duracionMs() == 500), "Track memory/while/continue");
        check(voces(isolation,"segunda").stream().allMatch(e -> e.nota() == 60 && e.duracionMs() == 250), "Independent tempo/global snapshots");
        PartituraMidi captures = plan(compilar("""
            definir raiz = nota DO4;
            tempo 120;
            pista antes instrumento piano { tocar(raiz, negra); }
            raiz = nota RE4;
            tempo 60;
            pista despues instrumento piano { tocar(raiz, negra); }
            """));
        check(voces(captures,"antes").get(0).nota() == 60 && voces(captures,"antes").get(0).duracionMs() == 500,
            "Track captures globals/BPM at its own declaration");
        check(voces(captures,"despues").get(0).nota() == 62 && voces(captures,"despues").get(0).duracionMs() == 1000,
            "Later global changes affect only subsequent track declarations");
        PartituraMidi legacy = plan(compilar("definir pista = 1; definir instrumento = nota DO4; tocar(instrumento); silencio;"));
        check(legacy.pistas().size() == 1 && legacy.duracionMs() == 500, "Old identifiers and implicit track");
        check(plan(compilar("acorde grupo(nota DO4, nota MI4); tocar(DO4);")).duracionMs() == 250, "Legacy chord definitions preserved");
        PartituraMidi many = plan(compilar(pistas(15)));
        check(many.pistas().stream().map(PartituraMidi.Pista::canal).toList().equals(List.of(0,1,2,3,4,5,6,7,8,10,11,12,13,14,15)), "15 exclusive channels; channel 10 reserved");
        errorSemantico(pistas(16));
        try { plan(compilar("tocar(do4); " + pistas(15))); throw new AssertionError("Expected channel exhaustion including implicit track"); }
        catch (IllegalArgumentException expected) { check(expected.getMessage().contains("canales"), "Channel diagnostic"); }
        errorSemantico("pista una instrumento desconocido { tocar(do4); }");
        errorSemantico("pista una instrumento piano {} pista una instrumento cuerdas {}");
        errorSemantico("mientras (false) { pista una instrumento piano {} }");
        errorSemantico("pista una instrumento piano { pista dos instrumento cuerdas {} }");
        errorSemantico("acorde(DO4, negra);");
        errorSemantico("acorde(DO4, MI4, \"negra\");");
        errorSemantico("acorde(DO4, true, negra);");
        errorSemantico("pista una instrumento piano { definir local = 1; } mostrar(local);");
        PartituraMidi switches = plan(compilar("""
            pista una instrumento sintetizador {
                definir opcion = 2;
                segun (opcion) { caso 1: { tocar(do4); } caso 2: { acorde(mi4,sol4,si4,negra); } defecto: { silencio; } }
                repetir 3 veces { romper; tocar(do5); }
            }
            """));
        check(switches.eventos().size() == 3 && switches.duracionMs() == 500, "Switch/break inside a track");

        Path asm = Path.of(".validation/asm-protegido.asm"); Files.writeString(asm,"KEEP");
        sintax compiled = MidiChecks.compilar(Files.readString(Path.of("MultipistaDemo.ns")));
        compiled.genC3D.optimizar();
        try { new GeneradorASM().generarArchivo(compiled.genC3D.cuadruplosOptimizados,asm.toString()); throw new AssertionError("ASM accepted multitrack"); }
        catch (IllegalArgumentException expected) { check(expected.getMessage().contains("F6"), "ASM diagnostic"); }
        check(Files.readString(asm).equals("KEEP"), "ASM was truncated");
        check(plan(ProgramaMusical.desde(compiled)).eventos().equals(demo.eventos()), "Optimizer preserves new IR");
        SalidaAuditable exhausted = new SalidaAuditable();
        try (ReproductorMidi player = new ReproductorMidi(() -> exhausted)) {
            MidiChecks.ObservadorPrueba failed = new MidiChecks.ObservadorPrueba();
            player.reproducir(compilar("tocar(do4); " + pistas(15)), failed); failed.esperar();
            check(failed.error instanceof IllegalArgumentException && exhausted.cerrada && exhausted.on.isEmpty(),
                "Channel exhaustion must close resources before any note");
        }

        SalidaAuditable output = new SalidaAuditable();
        try (ReproductorMidi player = new ReproductorMidi(() -> output)) {
            MidiChecks.ObservadorPrueba done = new MidiChecks.ObservadorPrueba();
            player.reproducir(compilar("pista una instrumento piano { tocar(do4, 125); } pista dos instrumento cuerdas { acorde(do4, mi4, sol4, 250); }"), done);
            done.esperar();
            check(done.error == null && output.on.size() == 4, "Sequencer delivered all voices: " + done.error);
            check(output.programas.get(0) == 0 && output.programas.get(1) == 48, "PROGRAM_CHANGE per channel");
            check(output.sonando.isEmpty() && output.cerrada, "Natural-end cleanup");
            long min = output.on.stream().mapToLong(SalidaAuditable.Nota::tiempo).min().orElseThrow();
            long max = output.on.stream().mapToLong(SalidaAuditable.Nota::tiempo).max().orElseThrow();
            check(TimeUnit.NANOSECONDS.toMillis(max-min) < 50, "Tracks did not start together");
        }
        SalidaAuditable longOutput = new SalidaAuditable();
        try (ReproductorMidi player = new ReproductorMidi(() -> longOutput)) {
            MidiChecks.ObservadorPrueba stopped = new MidiChecks.ObservadorPrueba();
            player.reproducir(compilar("pista una instrumento piano { acorde(do4,mi4,sol4,30000); } pista dos instrumento bajo { tocar(do2,30000); }"),stopped);
            check(longOutput.primera.await(1,TimeUnit.SECONDS),"Long chord start");
            player.detener(); stopped.esperar(); int count = longOutput.on.size(); Thread.sleep(30);
            check(stopped.detenido && longOutput.cerrada && longOutput.sonando.isEmpty() && count == longOutput.on.size(),"Immediate Stop/no late noteOn");
        }
        try { plan(compilar("pista una instrumento piano { mientras(true) {} }")); throw new AssertionError("Infinite preparation was not bounded"); }
        catch (IllegalArgumentException expected) { check(expected.getMessage().contains("millón"),"Preparation limit"); }
        System.out.println("MULTIPISTA OK: timelines, 3 instruments, chords, BPM, scope, loops, 15-channel limit, sequencer, Stop and protected ASM.");
    }
}
