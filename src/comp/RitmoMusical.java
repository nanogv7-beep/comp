package comp;

import java.util.Locale;

/** Shared language contract for the semantic analyzer, MIDI and the 8086 backend. */
public final class RitmoMusical {
    public static final int DURACION_PREDETERMINADA_MS = 250;
    public static final int DURACION_MAXIMA_MS = 30000;
    public static final int BPM_PREDETERMINADO = 120;
    public static final int BPM_MINIMO = 20;
    public static final int BPM_MAXIMO = 400;

    private RitmoMusical() {}

    public static boolean usaRitmo(Cuarteto q) {
        return q.operador.equals("TEMPO") || q.operador.equals("DURACION_FIGURA")
            || ((q.operador.equals("TOCAR") || q.operador.equals("SILENCIO"))
                && q.arg2 != null && !q.arg2.isEmpty());
    }

    /** Contextual identifiers, expressed as sixteenth-note units. Zero means not a figure. */
    public static int unidadesFigura(String nombre) {
        return switch (nombre.toLowerCase(Locale.ROOT)) {
            case "redonda" -> 16;
            case "blanca" -> 8;
            case "negra" -> 4;
            case "corchea" -> 2;
            case "semicorchea" -> 1;
            default -> 0;
        };
    }

    public static int validarDuracion(int ms) {
        if (ms < 1 || ms > DURACION_MAXIMA_MS)
            throw new IllegalArgumentException("La duración debe ser un entero entre 1 y " + DURACION_MAXIMA_MS + " ms.");
        return ms;
    }

    public static int validarTempo(int bpm) {
        if (bpm < BPM_MINIMO || bpm > BPM_MAXIMO)
            throw new IllegalArgumentException("El tempo debe estar entre " + BPM_MINIMO + " y " + BPM_MAXIMO + " BPM.");
        return bpm;
    }

    public static int duracionFigura(int unidades, int bpm) {
        validarTempo(bpm);
        if (unidades != 1 && unidades != 2 && unidades != 4 && unidades != 8 && unidades != 16)
            throw new IllegalArgumentException("Figura musical sin inicializar o inválida.");
        // Integer rounding, identical to the DX:AX calculation emitted for 8086.
        return validarDuracion((15000 * unidades + bpm / 2) / bpm);
    }
}
