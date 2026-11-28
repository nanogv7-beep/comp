package comp;

import java.nio.file.*;
import java.util.regex.*;
import javax.swing.text.Segment;
import org.fife.ui.rsyntaxtextarea.*;

public class EditorChecks {
    private static void check(boolean ok, String message) {
        if (!ok) throw new AssertionError(message);
    }
    private static Token tokens(String line, int state, int offset) {
        return new NotaScriptTokenMaker().getTokenList(new Segment(line.toCharArray(), 0, line.length()), state, offset);
    }
    private static void type(String text, int expected) {
        Token token = tokens(text, TokenTypes.NULL, 11);
        check(token.getType() == expected, text + ": " + token.getType() + " != " + expected);
        check(token.getOffset() == 11 && text.equals(token.getLexeme()), "offset/lexeme " + text);
    }
    public static void main(String[] args) throws Exception {
        Matcher keyword = Pattern.compile("keywords\\.put\\(\"([^\"]+)\"").matcher(Files.readString(Path.of("src/comp/Lexer.flex")));
        int count = 0;
        while (keyword.find()) {
            String word = keyword.group(1);
            int expected = word.matches("do|re|mi|fa|sol|la") ? TokenTypes.LITERAL_CHAR
                : word.matches("true|false") ? TokenTypes.LITERAL_BOOLEAN : TokenTypes.RESERVED_WORD;
            type(word, expected);
            count++;
        }
        for (String note : new String[]{"si", "Do#4", "reb3", "SOL8"}) type(note, TokenTypes.LITERAL_CHAR);
        type("do9", TokenTypes.ERROR_IDENTIFIER);
        type("do##4", TokenTypes.ERROR_IDENTIFIER);
        type("piano", TokenTypes.RESERVED_WORD_2);
        type("pista", TokenTypes.RESERVED_WORD_2);
        type("instrumento", TokenTypes.RESERVED_WORD_2);
        check(new Lexer(new java.io.StringReader("pista")).nextToken().getType() == Tokens.Identificador,
            "Contextual pista must preserve old identifiers");
        type("negra", TokenTypes.RESERVED_WORD_2);
        type("semicorchea", TokenTypes.RESERVED_WORD_2);
        type("melodiaExtra", TokenTypes.IDENTIFIER);
        type("nombre-invalido", TokenTypes.ERROR_IDENTIFIER);
        type("42", TokenTypes.LITERAL_NUMBER_DECIMAL_INT);
        type("1.25", TokenTypes.LITERAL_NUMBER_FLOAT);
        type("1.2.3", TokenTypes.ERROR_IDENTIFIER);
        type("yy", TokenTypes.OPERATOR);
        type("||", TokenTypes.OPERATOR);
        type("\"do4 // texto\"", TokenTypes.LITERAL_STRING_DOUBLE_QUOTE);
        type("\"sin cerrar", TokenTypes.ERROR_STRING_DOUBLE);
        type("// nota do4", TokenTypes.COMMENT_EOL);
        for (int state : new int[]{TokenTypes.COMMENT_MULTILINE, TokenTypes.COMMENT_DOCUMENTATION}) {
            String start = state == TokenTypes.COMMENT_MULTILINE ? "/* nota" : "& nota";
            String end = state == TokenTypes.COMMENT_MULTILINE ? "*/ mostrar" : "& mostrar";
            check(tokens(start, TokenTypes.NULL, 0).getType() == state, "opening comment");
            check(tokens("", state, 8).getType() == state, "empty comment line");
            check(tokens("do4", state, 9).getType() == state, "continued comment");
            Token token = tokens(end, state, 12);
            check(token.getType() == state, "closing comment");
            while (token != null && token.getType() != TokenTypes.RESERVED_WORD) token = token.getNextToken();
            check(token != null && "mostrar".equals(token.getLexeme()), "code after closing comment");
        }
        System.out.println("Editor checks passed: " + count + " real keywords, notes, strings, numbers, comments and offsets.");
    }
}
