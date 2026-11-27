package comp;

import java.io.StringReader;
import java.nio.file.*;
import java.util.*;

/** Run against both the original and migrated classes; compare the output files. */
public class CompilerRegression {
    public static void main(String[] args) throws Exception {
        Path output = Path.of(args[0]);
        Files.createDirectories(output);
        List<String> samples = List.of(
            Files.readString(Path.of("tests/fixtures/complete.ns")),
            "seccion: Prueba { definir valor = 7; mostrar(valor); tocar(do4); } fin",
            "seccion: Prueba { definir valor = ; mostrar(desconocido); } fin",
            "seccion: Prueba { @ mostrar(\"sin cerrar); } fin");
        StringBuilder report = new StringBuilder();
        for (int i = 0; i < samples.size(); i++) {
            report.append("CASE ").append(i).append('\n');
            Lexer lexer = new Lexer(new StringReader(samples.get(i)));
            for (int n = 0; n < 10000; n++) {
                TokenAlmacen t = lexer.nextToken();
                report.append(t.getType()).append('|').append(t.getValue()).append('|')
                    .append(t.getLine()).append('|').append(t.getColumn()).append('\n');
                if (t.getType() == Tokens.EOF) break;
            }
            sintax parser = new sintax(new LexerCup(new StringReader(samples.get(i))));
            try { parser.parse(); } catch (Exception e) { report.append(e.getClass().getName()).append('\n'); }
            report.append(parser.getErrores()).append('\n').append(parser.getErroresSemanticos()).append('\n');
            for (Cuarteto c : parser.genC3D.cuadruplos)
                report.append(c.operador).append('|').append(c.arg1).append('|').append(c.arg2).append('|').append(c.resultado).append('\n');
            parser.genC3D.optimizar();
            new GeneradorASM().generarArchivo(parser.genC3D.cuadruplosOptimizados, output.resolve(i + ".asm").toString());
        }
        Files.writeString(output.resolve("compiler.txt"), report);
        Properties expected = new Properties();
        try (var reader = Files.newBufferedReader(Path.of("tests/compiler-expected.properties"))) {
            expected.load(reader);
        }
        for (String name : expected.stringPropertyNames()) {
            String content = Files.readString(output.resolve(name)).replace("\r\n", "\n");
            String hash = HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256")
                .digest(content.getBytes(java.nio.charset.StandardCharsets.UTF_8)));
            if (!hash.equals(expected.getProperty(name))) throw new AssertionError("Compiler regression: " + name);
        }
        System.out.println("Regression snapshots: " + output);
    }
}
