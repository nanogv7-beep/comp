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
        default void acorde(List<Integer> notas, int duracionMs) throws Exception {
            throw new IllegalStateException("Los acordes requieren el secuenciador MIDI.");
        }
        default String leer(String mensaje) throws Exception {
            throw new IllegalStateException("Este programa necesita una entrada con leer().");
        }
    }

    private record Operando(String variable, Object constante) {
        Object valor(Map<String, Object> memoria) {
            return variable == null ? constante : memoria.getOrDefault(variable, 0);
        }
    }
    private record Instruccion(String op, Operando a, Operando b, String destino, List<Operando> notas) {}
    private record PistaCodigo(String id, String nombre, int instrumento, ProgramaMusical codigo) {}
    private record Estado(Map<String, Object> memoria, int bpm) {}
    private final List<Instruccion> instrucciones;
    private final Map<String, Integer> etiquetas;
    private final List<PistaCodigo> pistas;

    private ProgramaMusical(List<Instruccion> instrucciones, Map<String, Integer> etiquetas) {
        this(instrucciones, etiquetas, List.of());
    }
    private ProgramaMusical(List<Instruccion> instrucciones, Map<String, Integer> etiquetas, List<PistaCodigo> pistas) {
        this.instrucciones = List.copyOf(instrucciones);
        this.etiquetas = Map.copyOf(etiquetas);
        this.pistas = List.copyOf(pistas);
    }

    public static ProgramaMusical desde(sintax compilado) {
        if (!compilado.getErrores().isEmpty() || !compilado.getErroresSemanticos().isEmpty())
            throw new IllegalArgumentException("Corrige los errores antes de reproducir.");
        List<Cuarteto> global = new ArrayList<>(), actual = global;
        List<PistaCodigo> pistas = new ArrayList<>(); String nombre = null, id = null; int instrumento = 0;
        for (Cuarteto q : compilado.genC3D.cuadruplos) {
            if (q.operador.equals("PISTA_INICIO")) {
                if (actual != global) throw new IllegalArgumentException("Pistas anidadas en el C3D.");
                nombre = q.arg1; id = q.resultado; instrumento = Integer.parseInt(q.arg2); actual = new ArrayList<>();
                global.add(new Cuarteto("CAPTURA_PISTA", "", "", id));
            } else if (q.operador.equals("PISTA_FIN")) {
                if (actual == global) throw new IllegalArgumentException("Fin de pista sin inicio.");
                pistas.add(new PistaCodigo(id, nombre, instrumento, desdeCodigo(compilado, actual))); actual = global;
            } else actual.add(q);
        }
        if (actual != global) throw new IllegalArgumentException("Pista incompleta en el C3D.");
        ProgramaMusical resultado = desdeCodigo(compilado, global);
        return new ProgramaMusical(resultado.instrucciones, resultado.etiquetas, pistas);
    }

    private static ProgramaMusical desdeCodigo(sintax compilado, List<Cuarteto> fuente) {
        Set<String> variables = new HashSet<>();
        for (Cuarteto q : fuente) {
            if (!Set.of("LABEL", "GOTO", "IF_FALSE", "IF_TRUE", "CAPTURA_PISTA").contains(q.operador)
                    && q.resultado != null && !q.resultado.isEmpty()) variables.add(q.resultado);
        }
        List<Instruccion> codigo = new ArrayList<>();
        Map<String, Integer> labels = new HashMap<>();
        for (Cuarteto q : fuente) {
            if (q.operador.equals("LABEL") && labels.put(q.resultado, codigo.size()) != null)
                throw new IllegalArgumentException("Etiqueta duplicada: " + q.resultado);
            String duracion = q.arg2;
            if ((q.operador.equals("TOCAR") || q.operador.equals("SILENCIO"))
                    && (duracion == null || duracion.isEmpty())) duracion = String.valueOf(DURACION_MS);
            List<Operando> notas = q.operador.equals("ACORDE")
                ? Arrays.stream(q.arg1.split("[|]", -1)).map(n -> operando(n, variables, compilado)).toList() : List.of();
            codigo.add(new Instruccion(q.operador, operando(q.operador.equals("ACORDE") ? "" : q.arg1, variables, compilado),
                    operando(duracion, variables, compilado), q.resultado, notas));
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
        if (!pistas.isEmpty()) throw new IllegalStateException("Un programa multipista se ejecuta con planificar().");
        ejecutarInterno(eventos, cancelado, Map.of(), RitmoMusical.BPM_PREDETERMINADO, Long.MAX_VALUE, new HashMap<>());
    }

    public boolean usaSecuenciador() {
        // Preserve interactive/infinite legacy programs. New multitrack/polyphonic pieces are finite scores.
        return !pistas.isEmpty() || instrucciones.stream().anyMatch(q -> q.op.equals("ACORDE"))
            || instrucciones.stream().noneMatch(q -> q.op.equals("LEER") || q.op.equals("GOTO"));
    }

    public PartituraMidi planificar(Eventos entrada, BooleanSupplier cancelado) throws Exception {
        List<PartituraMidi.Linea> lineas = new ArrayList<>();
        PartituraMidi.Linea base = new PartituraMidi.Linea("<predeterminada>", InstrumentosMidi.PREDETERMINADO, entrada);
        Map<String, Estado> capturas = new HashMap<>();
        ejecutarInterno(base, cancelado, Map.of(), RitmoMusical.BPM_PREDETERMINADO, 1000000, capturas);
        if (base.posicion > 0 || pistas.isEmpty()) lineas.add(base);
        if (lineas.size() + pistas.size() > InstrumentosMidi.MAX_PISTAS_MELODICAS)
            throw new IllegalArgumentException("Se agotaron los canales MIDI: máximo 15 pistas, incluyendo la predeterminada si contiene música.");
        int cantidadEventos = base.eventos.size();
        for (PistaCodigo p : pistas) {
            if (cancelado.getAsBoolean()) throw new InterruptedException();
            PartituraMidi.Linea linea = new PartituraMidi.Linea(p.nombre, p.instrumento, entrada);
            Estado contexto = capturas.get(p.id);
            if (contexto == null) throw new IllegalArgumentException("La pista no tiene un contexto de declaración: " + p.nombre);
            p.codigo.ejecutarInterno(linea, cancelado, contexto.memoria, contexto.bpm, 1000000, new HashMap<>());
            cantidadEventos += linea.eventos.size();
            if (cantidadEventos > PartituraMidi.MAX_EVENTOS)
                throw new IllegalArgumentException("La partitura supera 100000 eventos MIDI.");
            lineas.add(linea);
        }
        return new PartituraMidi(lineas);
    }

    private Estado ejecutarInterno(Eventos eventos, BooleanSupplier cancelado, Map<String, Object> inicial,
                                  int tempoInicial, long limite, Map<String, Estado> capturas) throws Exception {
        Map<String, Object> memoria = new HashMap<>(inicial);
        int pc = 0;
        int bpm = tempoInicial;
        long pasos = 0;
        while (pc < instrucciones.size()) {
            if (cancelado.getAsBoolean() || Thread.currentThread().isInterrupted()) throw new InterruptedException();
            if (++pasos > limite) throw new IllegalArgumentException("La preparación MIDI supera un millón de instrucciones por pista. Revisa ciclos infinitos.");
            if ((pasos & 1023) == 0) Thread.sleep(1); // Also yield in loops with no sound.
            Instruccion q = instrucciones.get(pc++);
            Object a = q.a.valor(memoria);
            Object b = q.b.valor(memoria);
            switch (q.op) {
                case "=": memoria.put(q.destino, a); break;
                case "CAPTURA_PISTA": capturas.put(q.destino, new Estado(new HashMap<>(memoria), bpm)); break;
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
                case "ACORDE":
                    List<Integer> voces = new ArrayList<>();
                    for (Operando voz : q.notas) {
                        int frecuenciaVoz = numero(voz.valor(memoria));
                        if (frecuenciaVoz >= 40) voces.add(frecuenciaAMidi(frecuenciaVoz));
                    }
                    eventos.acorde(voces, RitmoMusical.validarDuracion((short) numero(b)));
                    break;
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
        return new Estado(memoria, bpm);
    }
}
