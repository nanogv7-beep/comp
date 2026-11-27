package comp;

import java.awt.*;
import javax.swing.*;
import com.formdev.flatlaf.FlatDarkLaf;
import org.fife.ui.rsyntaxtextarea.*;
import org.fife.ui.rtextarea.RTextScrollPane;

public final class NotaScriptTheme {
    public static final Color BACKGROUND = new Color(0x191820);
    public static final Color PANEL = new Color(0x23212D);
    public static final Color TEXT = new Color(0xE5E1F0);
    public static final Color MUTED = new Color(0x9992AB);
    public static final Color PURPLE = new Color(0xB69AF7);
    public static final Color GREEN = new Color(0x8CD7AE);
    public static final Color RED = new Color(0xFF879C);

    private NotaScriptTheme() {}

    public static void install() {
        FlatDarkLaf.setup();
        UIManager.put("Component.accentColor", PURPLE);
        UIManager.put("Component.focusColor", PURPLE);
        UIManager.put("Component.arc", 10);
        UIManager.put("Button.arc", 10);
        UIManager.put("Panel.background", PANEL);
        UIManager.put("TextArea.background", BACKGROUND);
        UIManager.put("TextArea.foreground", TEXT);
        UIManager.put("Table.background", BACKGROUND);
        UIManager.put("Table.foreground", TEXT);
        UIManager.put("Table.selectionBackground", new Color(0x493961));
        UIManager.put("MenuBar.background", PANEL);
        UIManager.put("ToolBar.background", PANEL);
        UIManager.put("TabbedPane.background", PANEL);
        UIManager.put("TabbedPane.underlineColor", PURPLE);
        UIManager.put("SplitPane.background", PANEL);
        UIManager.put("SplitPaneDivider.draggingColor", PURPLE);
    }

    public static Font codeFont(int size) {
        boolean consolas = java.util.Arrays.asList(GraphicsEnvironment.getLocalGraphicsEnvironment()
                .getAvailableFontFamilyNames()).contains("Consolas");
        return new Font(consolas ? "Consolas" : Font.MONOSPACED, Font.PLAIN, size);
    }

    public static RTextScrollPane configure(RSyntaxTextArea editor) {
        ((AbstractTokenMakerFactory) TokenMakerFactory.getDefaultInstance())
            .putMapping("text/notascript", NotaScriptTokenMaker.class.getName());
        editor.setSyntaxEditingStyle("text/notascript");
        editor.setFont(codeFont(15));
        editor.setTabSize(4);
        editor.setTabsEmulated(true);
        editor.setBackground(BACKGROUND);
        editor.setForeground(TEXT);
        editor.setCaretColor(PURPLE);
        editor.setCurrentLineHighlightColor(new Color(0x25222F));
        editor.setSelectionColor(new Color(0x493961));
        editor.setMatchedBracketBGColor(new Color(0x493961));
        editor.setMatchedBracketBorderColor(PURPLE);
        editor.setMargin(new Insets(12, 12, 12, 12));
        SyntaxScheme scheme = editor.getSyntaxScheme();
        for (int i = 0; i < scheme.getStyleCount(); i++) {
            Style style = scheme.getStyle(i);
            if (style != null) { style.foreground = TEXT; style.background = null; style.font = null; }
        }
        scheme.getStyle(TokenTypes.RESERVED_WORD).foreground = PURPLE;
        scheme.getStyle(TokenTypes.RESERVED_WORD_2).foreground = new Color(0x8CCEE8);
        scheme.getStyle(TokenTypes.LITERAL_CHAR).foreground = new Color(0xF3BC82);
        scheme.getStyle(TokenTypes.LITERAL_STRING_DOUBLE_QUOTE).foreground = GREEN;
        scheme.getStyle(TokenTypes.LITERAL_BOOLEAN).foreground = new Color(0xF29CCB);
        scheme.getStyle(TokenTypes.LITERAL_NUMBER_DECIMAL_INT).foreground = new Color(0x8CCEE8);
        scheme.getStyle(TokenTypes.LITERAL_NUMBER_FLOAT).foreground = new Color(0x8CCEE8);
        for (int type : new int[]{TokenTypes.COMMENT_EOL, TokenTypes.COMMENT_MULTILINE, TokenTypes.COMMENT_DOCUMENTATION})
            scheme.getStyle(type).foreground = MUTED;
        for (int type : new int[]{TokenTypes.ERROR_IDENTIFIER, TokenTypes.ERROR_STRING_DOUBLE})
            scheme.getStyle(type).foreground = RED;
        RTextScrollPane scroll = new RTextScrollPane(editor);
        scroll.setBorder(BorderFactory.createEmptyBorder());
        scroll.getGutter().setBackground(BACKGROUND);
        scroll.getGutter().setLineNumberColor(MUTED);
        scroll.getGutter().setLineNumberFont(editor.getFont().deriveFont(12f));
        return scroll;
    }
}
