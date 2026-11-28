package comp;

import java.util.Locale;
import java.util.Map;

/** General MIDI program numbers are zero-based; channel 9 is never allocated here. */
public final class InstrumentosMidi {
    public static final int PREDETERMINADO = 80;
    public static final int MAX_PISTAS_MELODICAS = 15;
    private static final Map<String, Integer> PROGRAMAS = Map.of(
        "piano", 0, "guitarra", 24, "bajo", 33, "bajo_electrico", 33,
        "cuerdas", 48, "sintetizador", 80);
    private InstrumentosMidi() {}
    public static int programa(String nombre) {
        Integer n = PROGRAMAS.get(nombre.toLowerCase(Locale.ROOT));
        if (n == null) throw new IllegalArgumentException("Instrumento desconocido: " + nombre
            + ". Usa piano, guitarra, bajo_electrico, cuerdas o sintetizador.");
        return n;
    }
    public static boolean esNombre(String nombre) { return PROGRAMAS.containsKey(nombre.toLowerCase(Locale.ROOT)); }
    public static int canal(int indice) {
        if (indice < 0 || indice >= MAX_PISTAS_MELODICAS)
            throw new IllegalArgumentException("Se agotaron los canales MIDI: máximo 15 pistas melódicas; canal 10 reservado.");
        return indice < 9 ? indice : indice + 1;
    }
    public static boolean operacionMultipista(Cuarteto q) {
        return q.operador.equals("PISTA_INICIO") || q.operador.equals("PISTA_FIN") || q.operador.equals("ACORDE");
    }
    public static void validarAsm(java.util.List<Cuarteto> codigo) {
        if (codigo.stream().anyMatch(InstrumentosMidi::operacionMultipista))
            throw new IllegalArgumentException("ASM 8086 no admite pistas, instrumentos ni acordes simultáneos. "
                + "Usa F6 para reproducir este programa por MIDI. El archivo ASM existente se conserva.");
    }
}
