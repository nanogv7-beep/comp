package comp;

import java.nio.charset.StandardCharsets;
import java.util.*;
import javax.sound.midi.*;

/** Immutable, evaluated musical IR. Musical tracks and MIDI channels are distinct identities. */
public final class PartituraMidi {
    public record EventoMusical(String pista, long inicioMs, int duracionMs, int nota,
                                 int instrumento, int canal) {}
    public record Pista(String nombre, int instrumento, int canal, long duracionMs) {}
    static final int MAX_EVENTOS = 100000;
    static final long MAX_DURACION_MS = 24L * 60 * 60 * 1000;
    private final List<Pista> pistas;
    private final List<EventoMusical> eventos;
    private final long duracionMs;

    static final class Linea implements ProgramaMusical.Eventos {
        final String nombre;
        final int instrumento;
        final List<long[]> eventos = new ArrayList<>();
        final ProgramaMusical.Eventos entrada;
        long posicion;
        Linea(String nombre, int instrumento, ProgramaMusical.Eventos entrada) {
            this.nombre = nombre; this.instrumento = instrumento; this.entrada = entrada;
        }
        private void agregar(int nota, int ms) {
            RitmoMusical.validarDuracion(ms);
            if (eventos.size() >= MAX_EVENTOS) throw new IllegalArgumentException("La partitura supera 100000 eventos MIDI.");
            eventos.add(new long[]{posicion, ms, nota});
        }
        private void avanzar(int ms) {
            posicion = Math.addExact(posicion, ms);
            if (posicion > MAX_DURACION_MS) throw new IllegalArgumentException("La partitura supera 24 horas por pista.");
        }
        public void tocar(int nota, int ms) { agregar(nota, ms); avanzar(ms); }
        public void silencio(int ms) { agregar(-1, ms); avanzar(ms); }
        public void acorde(List<Integer> notas, int ms) {
            // One voice per key/channel. Duplicate unisons never receive conflicting noteOffs.
            for (int n : new LinkedHashSet<>(notas)) agregar(n, ms);
            avanzar(ms);
        }
        public String leer(String mensaje) throws Exception { return entrada.leer(mensaje); }
    }

    PartituraMidi(List<Linea> lineas) {
        List<Pista> p = new ArrayList<>(); List<EventoMusical> e = new ArrayList<>(); long total = 0;
        for (int i = 0; i < lineas.size(); i++) {
            Linea l = lineas.get(i); int canal = InstrumentosMidi.canal(i);
            p.add(new Pista(l.nombre, l.instrumento, canal, l.posicion));
            total = Math.max(total, l.posicion);
            for (long[] n : l.eventos) {
                if (e.size() >= MAX_EVENTOS) throw new IllegalArgumentException("La partitura supera 100000 eventos MIDI.");
                e.add(new EventoMusical(l.nombre, n[0], (int) n[1], (int) n[2], l.instrumento, canal));
            }
        }
        pistas = List.copyOf(p); eventos = List.copyOf(e); duracionMs = total;
    }
    public List<Pista> pistas() { return pistas; }
    public List<EventoMusical> eventos() { return eventos; }
    public long duracionMs() { return duracionMs; }

    public Sequence secuencia() throws InvalidMidiDataException {
        // 1000 ticks/beat at 60 BPM means 1 tick = 1 ms. Musical BPM was resolved per track.
        Sequence sequence = new Sequence(Sequence.PPQ, 1000);
        Track conductor = sequence.createTrack();
        conductor.add(new MidiEvent(new MetaMessage(0x51, new byte[]{0x0f, 0x42, 0x40}, 3), 0));
        fin(conductor, duracionMs);
        for (Pista p : pistas) {
            Track track = sequence.createTrack();
            byte[] name = p.nombre.getBytes(StandardCharsets.UTF_8);
            track.add(new MidiEvent(new MetaMessage(3, name, name.length), 0));
            track.add(mensaje(ShortMessage.PROGRAM_CHANGE, p.canal, p.instrumento, 0, 0));
            track.add(mensaje(ShortMessage.CONTROL_CHANGE, p.canal, 7, 96, 0));
            for (EventoMusical n : eventos) if (n.pista.equals(p.nombre) && n.nota >= 0) {
                track.add(mensaje(ShortMessage.NOTE_ON, p.canal, n.nota, 90, n.inicioMs));
                track.add(mensaje(ShortMessage.NOTE_OFF, p.canal, n.nota, 0, n.inicioMs + n.duracionMs));
            }
            fin(track, p.duracionMs);
        }
        return sequence;
    }
    private static MidiEvent mensaje(int tipo, int canal, int a, int b, long tick) throws InvalidMidiDataException {
        return new MidiEvent(new ShortMessage(tipo, canal, a, b), tick);
    }
    private static void fin(Track track, long ms) throws InvalidMidiDataException {
        track.add(new MidiEvent(new MetaMessage(0x2f, new byte[0], 0), ms));
    }
}
