package comp;

/**
 * C3D shared by the MIDI and ASM backends. Rhythm ABI (2.1):
 * TOCAR: arg1=frequency/value, arg2=milliseconds; SILENCIO: arg2=milliseconds.
 * An empty duration keeps the legacy 250 ms. TEMPO uses arg1=BPM.
 * DURACION_FIGURA: arg1=sixteenth-note units, resultado=milliseconds temporary,
 * evaluated against the current runtime BPM. Labels and ordinary operations are unchanged.
 * 2.2: PISTA_INICIO arg1=name, arg2=GM program, resultado=scope; PISTA_FIN closes it.
 * ACORDE arg1=frequency operands separated by '|', arg2=ms. Planning resolves these
 * into PartituraMidi.EventoMusical (track, start, duration, note, program, channel).
 */
public class Cuarteto {
    public String operador;
    public String arg1;
    public String arg2;
    public String resultado;
    /** Descripción de la técnica de optimización aplicada a este cuádruplo. Vacío = sin cambios. */
    public String nota = "";

    public Cuarteto(String op, String arg1, String arg2, String res) {
        this.operador = op;
        this.arg1 = arg1;
        this.arg2 = arg2;
        this.resultado = res;
        this.nota = "";
    }

    @Override
    public String toString() {
        // Formato tabular para que se vea bonito en consola
        return String.format("%-10s | %-10s | %-10s | %-10s", operador, arg1, arg2, resultado);
    }
}
