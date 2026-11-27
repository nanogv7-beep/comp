package comp;

import java.io.StringReader;
import java.util.*;
import java.util.function.BooleanSupplier;

/** Immutable snapshot of original C3D. Executes control flow instead of flattening the source. */
public final class ProgramaMusical {
    public static final int DURACION_MS = RitmoMusical.DURACION_PREDETERMINADA_MS;

    public interface Eventos {
        void tocar(int notaMidi, int duracionMs) throws Exception;
        void silencio(int duracionMs) throws Exception;
        default String leer(String mensaje) throws Exception {
            throw new IllegalStateException("Este programa necesita una entrada con leer().");
        }
    }

    private record Operando(String variable, Object constante) {
        Object valor(Map<String, Object> memoria) {
            return variable == null ? constante : memoria.getOrDefault(variable, 0);
        }
    }
    private record Instruccion(String op, Operando a, Operando b, String destino) {}
    private final List<Instruccion> instrucciones;
    private final Map<String, Integer> etiquetas;

    private ProgramaMusical(List<Instruccion> instrucciones, Map<String, Integer> etiquetas) {
        this.instrucciones = List.copyOf(instrucciones);
        this.etiquetas = Map.copyOf(etiquetas);
    }

    public static ProgramaMusical desde(sintax compilado) {
        if (!compilado.getErrores().isEmpty() || !compilado.getErroresSemanticos().isEmpty())
            throw new IllegalArgumentException("Corrige los errores antes de reproducir.");
        Set<String> variables = new HashSet<>();
        for (Cuarteto q : compilado.genC3D.cuadruplos) {
            if (!Set.of("LABEL", "GOTO", "IF_FALSE", "IF_TRUE").contains(q.operador)
                    && q.resultado != null && !q.resultado.isEmpty()) variables.add(q.resultado);
        }
        List<Instruccion> codigo = new ArrayList<>();
        Map<String, Integer> labels = new HashMap<>();
        for (Cuarteto q : compilado.genC3D.cuadruplos) {
            if (q.operador.equals("LABEL") && labels.put(q.resultado, codigo.size()) != null)
                throw new IllegalArgumentException("Etiqueta duplicada: " + q.resultado);
            String duracion = q.arg2;
            if ((q.operador.equals("TOCAR") || q.operador.equals("SILENCIO"))
                    && (duracion == null || duracion.isEmpty())) duracion = String.valueOf(DURACION_MS);
            codigo.add(new Instruccion(q.operador, operando(q.arg1, variables, compilado),
                    operando(duracion, variables, compilado), q.resultado));
        }
        for (Instruccion q : codigo) {
            if (Set.of("GOTO", "IF_FALSE", "IF_TRUE").contains(q.op) && !labels.containsKey(q.destino))
                throw new IllegalArgumentException("Etiqueta inexistente: " + q.destino);
        }
        return new ProgramaMusical(codigo, labels);
    }

    private static Operando operando(String texto, Set<String> variables, sintax compilado) {
        if (texto == null || texto.isEmpty()) return new Operando(null, 0);
        if (variables.contains(texto) || compilado.tablaSimbolos.existe(texto)) return new Operando(texto, null);
        if (texto.equalsIgnoreCase("true")) return new Operando(null, 1);
        if (texto.equalsIgnoreCase("false")) return new Operando(null, 0);
        if (texto.startsWith("\"") && texto.endsWith("\"")) return new Operando(null, texto.substring(1, texto.length() - 1));
        try { return new Operando(null, ((int) Double.parseDouble(texto)) & 0xffff); }
        catch (NumberFormatException ignored) { }
        // This is an operand emitted by CUP, never source-code parsing. Reuse the existing lexical rule and converter.
        try {
            Lexer lexer = new Lexer(new StringReader(texto));
            TokenAlmacen t = lexer.nextToken();
            if (t.getType() == Tokens.NOTE && lexer.nextToken().getType() == Tokens.EOF)
                return new Operando(null, compilado.notaAFrecuencia(texto, 4));
        } catch (java.io.IOException ex) { throw new IllegalArgumentException(ex); }
        // Metadata such as tiempo_def/lista_obj has no executable numeric meaning in the current C3D.
        return new Operando(null, texto);
    }

    private static int numero(Object valor) {
        if (valor instanceof Number) return ((Number) valor).intValue() & 0xffff;
        throw new IllegalStateException("El código intermedio no conserva un valor numérico para: " + valor);
    }

    public static int frecuenciaAMidi(int frecuencia) {
        int midi = (int) Math.round(69 + 12 * Math.log(frecuencia / 440.0) / Math.log(2));
        if (frecuencia <= 0 || midi < 0 || midi > 127)
            throw new IllegalArgumentException("Frecuencia fuera del rango MIDI: " + frecuencia + " Hz");
        return midi;
    }

    public void ejecutar(Eventos eventos, BooleanSupplier cancelado) throws Exception {
        Map<String, Object> memoria = new HashMap<>();
        int pc = 0;
        int bpm = RitmoMusical.BPM_PREDETERMINADO;
        long pasos = 0;
        while (pc < instrucciones.size()) {
            if (cancelado.getAsBoolean() || Thread.currentThread().isInterrupted()) throw new InterruptedException();
            if ((++pasos & 1023) == 0) Thread.sleep(1); // Also yield in loops with no sound.
            Instruccion q = instrucciones.get(pc++);
            Object a = q.a.valor(memoria);
            Object b = q.b.valor(memoria);
            switch (q.op) {
                case "=": memoria.put(q.destino, a); break;
                case "LABEL": case "MOSTRAR": break; // Playback renders music, not text output.
                case "GOTO": pc = etiquetas.get(q.destino); break;
                case "IF_FALSE": if (numero(a) == 0) pc = etiquetas.get(q.destino); break;
                case "IF_TRUE": if (numero(a) != 0) pc = etiquetas.get(q.destino); break;
                case "TEMPO": bpm = RitmoMusical.validarTempo((short) numero(a)); break;
                case "DURACION_FIGURA":
                    memoria.put(q.destino, RitmoMusical.duracionFigura(numero(a), bpm));
                    break;
                case "TOCAR":
                    int frecuencia = numero(a);
                    int ms = RitmoMusical.validarDuracion((short) numero(b));
                    // The 8086 sound routine returns immediately for frequencies below 40 Hz.
                    if (frecuencia >= 40) eventos.tocar(frecuenciaAMidi(frecuencia), ms);
                    break;
                case "SILENCIO": eventos.silencio(RitmoMusical.validarDuracion((short) numero(b))); break;
                case "LEER":
                    String entrada = eventos.leer(String.valueOf(a));
                    try { memoria.put(q.destino, Integer.parseInt(entrada.trim()) & 0xffff); }
                    catch (NumberFormatException ex) { throw new IllegalArgumentException("leer() requiere un número entero."); }
                    break;
                default:
                    int x = numero(a), y = numero(b);
                    // Same WORD arithmetic as the ASM: wrap at 16 bits, unsigned DIV/MUL, signed comparisons.
                    int resultado = switch (q.op) {
                        case "+" -> x + y;
                        case "-" -> x - y;
                        case "*" -> x * y;
                        case "/" -> x / y;
                        case "%" -> x % y;
                        case "AND" -> x != 0 && y != 0 ? 1 : 0;
                        case "OR" -> x != 0 || y != 0 ? 1 : 0;
                        case "NOT" -> x == 0 ? 1 : 0;
                        case "==" -> x == y ? 1 : 0;
                        case "!=" -> x != y ? 1 : 0;
                        case "<" -> (short) x < (short) y ? 1 : 0;
                        case ">" -> (short) x > (short) y ? 1 : 0;
                        case "<=" -> (short) x <= (short) y ? 1 : 0;
                        case ">=" -> (short) x >= (short) y ? 1 : 0;
                        default -> throw new IllegalArgumentException("Operación C3D no soportada por MIDI: " + q.op);
                    };
                    memoria.put(q.destino, resultado & 0xffff);
            }
        }
    }
}
