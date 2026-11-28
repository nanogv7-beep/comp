package comp;

import java.awt.*;
import javax.swing.*;
import org.fife.ui.rsyntaxtextarea.RSyntaxTextArea;

/** Runtime layout kept outside the NetBeans-generated form. */
final class NotaScriptWorkspace extends JPanel {
    final JLabel position = new JLabel("Línea 1, columna 1");
    final JLabel status = new JLabel("Listo para componer");
    final JLabel filename = new JLabel("Sin título.ns");
    final JTabbedPane results = new JTabbedPane();
    final JSplitPane split;
    final JButton reproducir = new JButton("Reproducir", new Glyph("play"));
    final JButton detener = new JButton("Detener", new Glyph("stop"));

    NotaScriptWorkspace(RSyntaxTextArea editor, JTextArea console, JButton compile,
                        JMenuItem open, JMenuItem save, JMenuItem create, Runnable saveAs, Runnable asm) {
        super(new BorderLayout());
        setBackground(NotaScriptTheme.BACKGROUND);
        JToolBar tools = new JToolBar();
        tools.setFloatable(false);
        tools.setBorder(BorderFactory.createEmptyBorder(9, 14, 9, 14));
        JLabel brand = new JLabel("♫  NotaScript");
        brand.setFont(brand.getFont().deriveFont(Font.BOLD, 19f));
        brand.setForeground(NotaScriptTheme.PURPLE);
        tools.add(brand);
        JLabel version = new JLabel("  2.2   ");
        version.setForeground(NotaScriptTheme.MUTED);
        tools.add(version);
        tools.addSeparator(new Dimension(20, 24));
        tools.add(button("Nuevo", "new", () -> create.doClick()));
        tools.add(button("Abrir", "open", () -> open.doClick()));
        tools.add(button("Guardar", "save", () -> save.doClick()));
        tools.addSeparator(new Dimension(20, 24));
        compile.setIcon(new Glyph("play"));
        compile.setPressedIcon(null);
        compile.setRolloverIcon(null);
        compile.setText("Compilar");
        compile.setToolTipText("Compilar y generar ensamblador (F5)");
        compile.setHorizontalTextPosition(SwingConstants.RIGHT);
        compile.setVerticalTextPosition(SwingConstants.CENTER);
        compile.setForeground(NotaScriptTheme.PURPLE);
        tools.add(compile);
        tools.add(button("ASM", "asm", asm));
        tools.addSeparator(new Dimension(12, 24));
        reproducir.setToolTipText("Reproducir con MIDI (F6)");
        reproducir.setForeground(NotaScriptTheme.PURPLE);
        detener.setToolTipText("Detener reproducción (Mayús+F6)");
        detener.setEnabled(false);
        tools.add(reproducir);
        tools.add(detener);
        tools.add(Box.createHorizontalGlue());
        JLabel descriptor = new JLabel("COMPILADOR MUSICAL  ");
        descriptor.setForeground(NotaScriptTheme.MUTED);
        tools.add(descriptor);
        add(tools, BorderLayout.NORTH);

        JPanel editing = new JPanel(new BorderLayout());
        JPanel tab = new JPanel(new FlowLayout(FlowLayout.LEFT, 14, 9));
        JLabel note = new JLabel("♫");
        note.setForeground(NotaScriptTheme.PURPLE);
        tab.add(note);
        filename.setForeground(NotaScriptTheme.TEXT);
        tab.add(filename);
        tab.setBorder(BorderFactory.createMatteBorder(0, 0, 2, 0, NotaScriptTheme.PURPLE));
        editing.add(tab, BorderLayout.NORTH);
        editing.add(NotaScriptTheme.configure(editor), BorderLayout.CENTER);

        console.setBackground(NotaScriptTheme.BACKGROUND);
        console.setForeground(NotaScriptTheme.TEXT);
        console.setFont(NotaScriptTheme.codeFont(13));
        console.setMargin(new Insets(12, 16, 12, 16));
        console.setEditable(false);
        results.addTab("Errores y resultados", new JScrollPane(console));
        results.setMinimumSize(new Dimension(0, 110));
        editing.setMinimumSize(new Dimension(0, 180));
        split = new JSplitPane(JSplitPane.VERTICAL_SPLIT, editing, results);
        split.setContinuousLayout(true);
        split.setResizeWeight(0.76);
        split.setDividerSize(7);
        split.setBorder(BorderFactory.createEmptyBorder());
        add(split, BorderLayout.CENTER);

        JPanel bar = new JPanel(new BorderLayout(20, 0));
        bar.setBorder(BorderFactory.createEmptyBorder(7, 16, 7, 16));
        status.setForeground(NotaScriptTheme.GREEN);
        bar.add(status, BorderLayout.WEST);
        JPanel right = new JPanel(new FlowLayout(FlowLayout.RIGHT, 18, 0));
        position.setForeground(NotaScriptTheme.TEXT);
        right.add(position);
        JLabel language = new JLabel("NotaScript   •   UTF-8   •   4 espacios");
        language.setForeground(NotaScriptTheme.MUTED);
        right.add(language);
        bar.add(right, BorderLayout.EAST);
        add(bar, BorderLayout.SOUTH);

        bind(editor, "F5", "compile", compile::doClick);
        bind(editor, "F6", "play", reproducir::doClick);
        bind(editor, "shift F6", "stop", detener::doClick);
        bind(editor, "control N", "new", () -> create.doClick());
        bind(editor, "control O", "open", () -> open.doClick());
        bind(editor, "control S", "save", () -> save.doClick());
        bind(editor, "control shift S", "saveAs", saveAs);
        editor.addCaretListener(e -> {
            try {
                int line = editor.getLineOfOffset(e.getDot());
                position.setText("Línea " + (line + 1) + ", columna " + (e.getDot() - editor.getLineStartOffset(line) + 1));
            } catch (javax.swing.text.BadLocationException ignored) { }
        });
    }

    private static void bind(JComponent editor, String key, String name, Runnable run) {
        editor.getInputMap(JComponent.WHEN_IN_FOCUSED_WINDOW).put(KeyStroke.getKeyStroke(key), "notascript." + name);
        editor.getActionMap().put("notascript." + name, new AbstractAction() {
            @Override public void actionPerformed(java.awt.event.ActionEvent e) { run.run(); }
        });
    }

    private JButton button(String text, String glyph, Runnable run) {
        JButton button = new JButton(text, new Glyph(glyph));
        button.setToolTipText(text);
        button.addActionListener(e -> run.run());
        return button;
    }

    /** Small scalable line icons, with no platform font or external image dependency. */
    static final class Glyph implements Icon {
        private final String name;
        Glyph(String name) { this.name = name; }
        @Override public int getIconWidth() { return 18; }
        @Override public int getIconHeight() { return 18; }
        @Override public void paintIcon(Component c, Graphics graphics, int x, int y) {
            Graphics2D g = (Graphics2D) graphics.create();
            g.translate(x, y);
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g.setColor(NotaScriptTheme.PURPLE);
            g.setStroke(new BasicStroke(1.5f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
            switch (name) {
                case "play": g.fillPolygon(new int[]{5, 5, 14}, new int[]{3, 15, 9}, 3); break;
                case "stop": g.fillRoundRect(4, 4, 10, 10, 2, 2); break;
                case "open": g.drawPolyline(new int[]{2, 2, 7, 9, 16, 14, 2}, new int[]{14, 4, 4, 6, 6, 14, 14}, 7); break;
                case "save": g.drawRect(3, 2, 12, 14); g.drawRect(6, 2, 6, 5); g.drawRect(6, 11, 6, 5); break;
                case "asm": g.drawPolyline(new int[]{6, 2, 6}, new int[]{5, 9, 13}, 3); g.drawPolyline(new int[]{12, 16, 12}, new int[]{5, 9, 13}, 3); g.drawLine(10, 3, 8, 15); break;
                default: g.drawRect(4, 2, 10, 14); g.drawLine(6, 8, 12, 8); g.drawLine(9, 5, 9, 11);
            }
            g.dispose();
        }
    }
}
