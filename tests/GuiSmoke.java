package comp;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.lang.reflect.Field;
import java.nio.file.*;
import javax.imageio.ImageIO;
import javax.swing.*;

/** Real Swing smoke test; run in an isolated directory to preserve compiler output files. */
public class GuiSmoke {
    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
    private static Object field(Object object, String name) throws Exception {
        Field f = object.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(object);
    }
    private static JFileChooser chooser(Container container) {
        if (container instanceof JFileChooser) return (JFileChooser) container;
        for (Component c : container.getComponents()) {
            if (c instanceof Container) {
                JFileChooser found = chooser((Container) c);
                if (found != null) return found;
            }
        }
        return null;
    }
    public static void main(String[] args) throws Exception {
        final Throwable[] failure = {null};
        SwingUtilities.invokeAndWait(() -> {
            IDE ide = null;
            try {
                NotaScriptTheme.install();
                ide = new IDE();
                ide.setVisible(true);
                final IDE frame = ide;
                String source = "// Una pequeña composición\nseccion: Estudio {\n    definir pulso = 120;\n    definir sonido = nota DO octava 4;\n    tocar(sonido);\n    mostrar(\"Hola, NotaScript\");\n} fin\n";
                ide.cargarCodigo(source);
                check(!ide.getTitle().contains("*"), "Loading must not mark dirty");
                ide.jtpCodigo.append("// edición\n");
                check(ide.getTitle().endsWith("*"), "Document edit tracking");
                ide.jtpCodigo.undoLastAction();
                check(ide.jtpCodigo.getText().equals(source), "Undo");
                ide.jtpCodigo.redoLastAction();
                check(ide.jtpCodigo.getText().contains("// edición"), "Redo");
                ide.cargarCodigo(source);
                ide.jtpCodigo.setCaretPosition(source.indexOf("definir"));
                NotaScriptWorkspace workspace = (NotaScriptWorkspace) field(ide, "workspace");
                check(workspace.position.getText().contains("Línea 3"), "Caret line status");
                workspace.split.setDividerLocation(420);
                check(workspace.split.getDividerLocation() == 420, "Resizable split");
                ((JButton) field(ide, "btnCompilar")).doClick();
                JTextArea console = (JTextArea) field(ide, "jtaConsola");
                check(console.getText().contains("Compilación Exitosa"), console.getText());
                check(Files.size(Path.of("NotaScript_Output.asm")) > 0, "ASM output");
                check(workspace.status.getText().equals("Compilación exitosa"), "Compilation status");
                File saved = new File("smoke.ns").getAbsoluteFile();
                ide.dir.guardarArch(saved, ide);
                check(Files.readString(saved.toPath()).equals(source), "Save .ns");
                ide.cargarCodigo("");
                Timer approve = new Timer(120, e -> {
                    for (Window window : Window.getWindows()) {
                        if (!window.isShowing() || window == frame) continue;
                        JFileChooser found = chooser(window);
                        if (found != null) {
                            found.setSelectedFile(saved);
                            found.approveSelection();
                            ((Timer) e.getSource()).stop();
                            return;
                        }
                    }
                });
                approve.start();
                try { check(ide.dir.Abrir(ide), "Open .ns"); } finally { approve.stop(); }
                check(ide.jtpCodigo.getText().equals(source), "Open preserves code");
                check(!ide.getTitle().endsWith("*"), "Opened document clean");
                ((JButton) field(ide, "btnCompilar")).doClick();
                ide.validate();
                BufferedImage image = new BufferedImage(ide.getWidth(), ide.getHeight(), BufferedImage.TYPE_INT_RGB);
                Graphics2D g = image.createGraphics();
                ide.paint(g);
                g.dispose();
                ImageIO.write(image, "png", new File("notascript-2.png"));
                ide.jtpCodigo.append("@");
                check(field(ide, "parserCompilado") == null, "Edit invalidates stale compilation");
                ((JButton) field(ide, "btnCompilar")).doClick();
                check(console.getText().contains("ERRORES ENCONTRADOS"), "Error output");
                check(workspace.status.getText().contains("errores"), "Error status");
                System.out.println("GUI OK: launch, edit, undo/redo, caret, split, open, save, compile, errors and ASM.");
            } catch (Throwable e) { failure[0] = e; }
            finally { for (Window w : Window.getWindows()) w.dispose(); }
        });
        if (failure[0] != null) { failure[0].printStackTrace(); System.exit(1); }
        System.exit(0);
    }
}
