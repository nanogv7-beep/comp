package comp;

import java.io.StringReader;
import javax.swing.text.Segment;
import org.fife.ui.rsyntaxtextarea.*;

/** Presentation-only tokenizer. Keyword/note classification delegates to the real Lexer. */
public class NotaScriptTokenMaker extends AbstractTokenMaker {
    @Override public TokenMap getWordsToHighlight() { return new TokenMap(); }

    @Override public String[] getLineCommentStartAndEnd(int languageIndex) {
        return new String[] { "//", null };
    }

    private int classify(String text) {
        try {
            TokenAlmacen token = new Lexer(new StringReader(text)).nextToken();
            String name = token.getType().name();
            if (name.equals("ERROR")) return TokenTypes.ERROR_IDENTIFIER;
            if (name.equals("NOTE")) return TokenTypes.LITERAL_CHAR;
            if (name.equals("KW_TRUE") || name.equals("KW_FALSE")) return TokenTypes.LITERAL_BOOLEAN;
            if (name.startsWith("KW_")) return TokenTypes.RESERVED_WORD;
            if (name.equals("Numero")) return TokenTypes.LITERAL_NUMBER_DECIMAL_INT;
            if (name.equals("NumeroDecimal")) return TokenTypes.LITERAL_NUMBER_FLOAT;
            if (name.equals("Identificador")) return Lexer.esFiguraMusical(text) || Lexer.esPalabraMultipista(text)
                    ? TokenTypes.RESERVED_WORD_2 : TokenTypes.IDENTIFIER;
            return TokenTypes.OPERATOR;
        } catch (Exception ex) { return TokenTypes.ERROR_IDENTIFIER; }
    }

    @Override public Token getTokenList(Segment segment, int initialType, int startOffset) {
        resetTokenList();
        String line = new String(segment.array, segment.offset, segment.count);
        int i = 0;
        int state = initialType;
        while (i < line.length()) {
            int start = i;
            int type;
            if (state == TokenTypes.COMMENT_MULTILINE || state == TokenTypes.COMMENT_DOCUMENTATION) {
                String end = state == TokenTypes.COMMENT_MULTILINE ? "*/" : "&";
                int close = line.indexOf(end, i);
                type = state;
                i = close < 0 ? line.length() : close + end.length();
                if (close >= 0) state = TokenTypes.NULL;
            } else if (line.startsWith("//", i)) {
                type = TokenTypes.COMMENT_EOL;
                i = line.length();
            } else if (line.startsWith("/*", i) || line.charAt(i) == '&') {
                boolean block = line.startsWith("/*", i);
                state = block ? TokenTypes.COMMENT_MULTILINE : TokenTypes.COMMENT_DOCUMENTATION;
                String end = block ? "*/" : "&";
                int close = line.indexOf(end, i + (block ? 2 : 1));
                type = state;
                i = close < 0 ? line.length() : close + end.length();
                if (close >= 0) state = TokenTypes.NULL;
            } else if (line.charAt(i) == '"') {
                boolean closed = false;
                for (i++; i < line.length();) {
                    char c = line.charAt(i++);
                    if (c == '\\' && i < line.length()) i++;
                    else if (c == '"') { closed = true; break; }
                }
                type = closed ? TokenTypes.LITERAL_STRING_DOUBLE_QUOTE : TokenTypes.ERROR_STRING_DOUBLE;
            } else if (Character.isWhitespace(line.charAt(i))) {
                while (i < line.length() && Character.isWhitespace(line.charAt(i))) i++;
                type = TokenTypes.WHITESPACE;
            } else if (isLetter(line.charAt(i)) || Character.isDigit(line.charAt(i)) || line.charAt(i) == '.') {
                boolean number = Character.isDigit(line.charAt(i)) || line.charAt(i) == '.';
                i++;
                while (i < line.length() && (isLetter(line.charAt(i)) || Character.isDigit(line.charAt(i))
                        || line.charAt(i) == '#' || (number && line.charAt(i) == '.'))) i++;
                // Lexer.flex also treats punctuation attached to identifiers as one invalid lexeme.
                if (!number && i < line.length() && "-@$#%&*".indexOf(line.charAt(i)) >= 0) {
                    while (i < line.length() && "-@$#%&*".indexOf(line.charAt(i)) >= 0) i++;
                    if (i < line.length() && isLetter(line.charAt(i))) {
                        do { i++; } while (i < line.length() && (isLetter(line.charAt(i)) || Character.isDigit(line.charAt(i))));
                    }
                }
                type = classify(line.substring(start, i));
            } else {
                i++;
                if (i < line.length() && java.util.Set.of("==", "!=", "<=", ">=", "||").contains(line.substring(start, i + 1))) i++;
                type = "{}()[];,:".indexOf(line.charAt(start)) >= 0 ? TokenTypes.SEPARATOR : classify(line.substring(start, i));
            }
            addToken(segment, segment.offset + start, segment.offset + i - 1, type, startOffset + start);
        }
        // Preserve the comment state even on empty lines.
        if (state == TokenTypes.COMMENT_MULTILINE || state == TokenTypes.COMMENT_DOCUMENTATION) {
            if (line.isEmpty()) addToken(segment, segment.offset, segment.offset - 1, state, startOffset);
        } else addNullToken();
        return firstToken;
    }

    private boolean isLetter(char c) {
        return c == '_' || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || "ÁÉÍÓÚáéíóúÑñÜü".indexOf(c) >= 0;
    }
}
