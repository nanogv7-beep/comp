package comp;

import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/** Portable, repeatable generator for the checked-in JFlex/CUP Java sources. */
public class RutaLexer {
    public static void main(String[] args) throws Exception {
        parserLexer("src/comp/Lexer.flex", "src/comp/lexerCUP.flex",
                new String[]{"-parser", "sintax", "src/comp/sintax.cup"});
    }

    public static void parserLexer(String ruta, String ruta2, String[] rutaS) throws Exception {
        String destino = Path.of(ruta).toAbsolutePath().getParent().toString();
        // Main.main initializes these defaults before parsing options; the embedded API does not.
        jflex.core.OptionUtils.setDefaultOptions();
        jflex.Main.generate(new String[]{"--nobak", "-d", destino, ruta, ruta2});
        List<String> cup = new ArrayList<>(List.of("-destdir", destino));
        cup.addAll(List.of(rutaS));
        java_cup.Main.main(cup.toArray(String[]::new));
    }
}
