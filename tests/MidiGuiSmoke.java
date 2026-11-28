package comp;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.nio.file.*;
import java.util.*;
import java.util.List;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
import javax.imageio.ImageIO;
import javax.swing.*;

/** Uses the real Windows Java Sound device and IDE, in an isolated working directory. */
public class MidiGuiSmoke {
    private static IDE ide;
    private static NotaScriptWorkspace workspace;
    private static final AtomicInteger pulses = new AtomicInteger();
    private static javax.swing.Timer heartbeat;

    private static void edt(Runnable action) throws Exception { SwingUtilities.invokeAndWait(action); }
    private static void check(boolean ok, String message) { MidiChecks.check(ok, message); }
    private static void waitFor(java.util.function.BooleanSupplier condition, int timeoutMs) throws Exception {
        long deadline = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(timeoutMs);
        while (!condition.getAsBoolean() && System.nanoTime() < deadline) Thread.sleep(10);
        check(condition.getAsBoolean(), "Timed out waiting for playback/UI");
    }
    private static void finished(ReproductorMidi player) throws Exception {
        waitFor(() -> !player.estaReproduciendo(), 20000);
        edt(() -> {}); // Drain status callbacks.
    }
    private static JOptionPane pane(Container parent) {
        if (parent instanceof JOptionPane) return (JOptionPane) parent;
        for (Component child : parent.getComponents()) if (child instanceof Container) {
            JOptionPane found = pane((Container) child);
            if (found != null) return found;
        }
        return null;
    }

    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]);
        List<Integer> emitted = new CopyOnWriteArrayList<>();
        List<Long> starts = new CopyOnWriteArrayList<>(), ends = new CopyOnWriteArrayList<>(), closeStarts = new CopyOnWriteArrayList<>();
        AtomicInteger opened = new AtomicInteger(), closed = new AtomicInteger();
        ReproductorMidi player = new ReproductorMidi(() -> {
            ReproductorMidi.Salida output = new ReproductorMidi.SalidaJavaSound();
            opened.incrementAndGet();
            return new ReproductorMidi.Salida() {
                public void iniciarNota(int n) { starts.add(System.nanoTime()); emitted.add(n); output.iniciarNota(n); }
                public void terminarNota(int n) { ends.add(System.nanoTime()); output.terminarNota(n); }
                public void apagar() { output.apagar(); }
                public void close() { closeStarts.add(System.nanoTime()); try { output.close(); } finally { closed.incrementAndGet(); } }
            };
        });
        try {
            String song = Files.readString(root.resolve("tests/fixtures/megalovania-2.1.ns"));
            Files.writeString(Path.of("NotaScript_Output.asm"), "ASM sentinel: MIDI must preserve this file");
            edt(() -> {
                NotaScriptTheme.install();
                ide = new IDE(player);
                workspace = (NotaScriptWorkspace) ide.getContentPane();
                ide.setVisible(true);
                heartbeat = new javax.swing.Timer(25, e -> pulses.incrementAndGet());
                heartbeat.start();
                ide.cargarCodigo(song);
                workspace.reproducir.doClick();
            });
            Thread.sleep(700);
            edt(() -> {
                BufferedImage image = new BufferedImage(ide.getWidth(), ide.getHeight(), BufferedImage.TYPE_INT_RGB);
                Graphics2D g = image.createGraphics();
                ide.paint(g); g.dispose();
                try { ImageIO.write(image, "png", Path.of("notascript-midi.png").toFile()); }
                catch (Exception ex) { throw new RuntimeException(ex); }
            });
            finished(player);
            List<Integer> expected = new ArrayList<>();
            for (int bass : new int[]{62, 60, 59, 58}) expected.addAll(List.of(bass, bass, 74, 69, 68, 67, 65, 62, 65, 67));
            check(emitted.equals(expected), "Real MIDI output order: " + emitted);
            check(pulses.get() >= 100, "Swing did not stay responsive");
            edt(() -> check(workspace.status.getText().equals("Reproducción finalizada"), workspace.status.getText()));
            check(Files.readString(Path.of("NotaScript_Output.asm")).startsWith("ASM sentinel"), "MIDI rewrote ASM");

            int[] songMs = {125, 125, 250, 375, 250, 250, 250, 125, 125, 125};
            for (int i = 0; i < 40; i++) timing(songMs[i % 10], starts.get(i), ends.get(i), "Megalovania note " + i);
            timing(500, ends.get(39), closeStarts.get(0), "Megalovania final rest");

            final int timingOffset = emitted.size();
            edt(() -> {
                ide.cargarCodigo("seccion: Pulso { tocar(do4, 125); silencio(125); tocar(re4, 250); silencio(250); "
                    + "tocar(mi4, 500); silencio(500); tocar(fa4, 1000); silencio(1000); } fin");
                workspace.reproducir.doClick();
            });
            finished(player);
            int[] holds = {125, 250, 500, 1000};
            for (int i = 0; i < holds.length; i++) {
                timing(holds[i], starts.get(timingOffset + i), ends.get(timingOffset + i), "Explicit note " + holds[i]);
                long next = i < 3 ? starts.get(timingOffset + i + 1) : closeStarts.get(1);
                timing(holds[i], ends.get(timingOffset + i), next, "Explicit rest " + holds[i]);
            }

            final int count = emitted.size();
            edt(() -> {
                ide.cargarCodigo("seccion: Larga { tocar(do4, 30000); } fin");
                workspace.reproducir.doClick();
            });
            waitFor(() -> emitted.size() > count, 5000);
            long stop = System.nanoTime();
            edt(() -> workspace.detener.doClick(0));
            long stopHandlerMs = TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - stop);
            finished(player);
            check(stopHandlerMs < 250, "Stop blocked Swing for " + stopHandlerMs + " ms");
            check(emitted.size() - count < 4, "Long song did not stop");
            edt(() -> check(workspace.status.getText().equals("Reproducción detenida"), "Stop status"));

            edt(() -> {
                ide.cargarCodigo("seccion: Entrada { definir valor = leer(\"Numero de repeticiones\"); repetir valor veces { tocar(la4); } } fin");
                workspace.reproducir.doClick();
            });
            AtomicBoolean inputVisible = new AtomicBoolean();
            for (int n = 0; n < 300 && !inputVisible.get(); n++) {
                edt(() -> { for (Window w : Window.getWindows()) if (w != ide && w.isShowing() && pane(w) != null) inputVisible.set(true); });
                Thread.sleep(10);
            }
            check(inputVisible.get(), "Nonmodal leer dialog did not open");
            edt(() -> workspace.detener.doClick(0));
            finished(player);
            edt(() -> {
                for (Window w : Window.getWindows())
                    check(w == ide || !w.isShowing() || pane(w) == null,
                        "Input dialog left open: " + w.getClass().getName() + " " + w.getName());
            });

            final int beforeInput = emitted.size();
            edt(() -> workspace.reproducir.doClick());
            AtomicBoolean answered = new AtomicBoolean();
            for (int n = 0; n < 300 && !answered.get(); n++) {
                edt(() -> {
                    for (Window w : Window.getWindows()) if (w != ide && w.isShowing()) {
                        JOptionPane p = pane(w);
                        if (p != null) { p.setInputValue("2"); p.setValue(JOptionPane.OK_OPTION); answered.set(true); }
                    }
                });
                Thread.sleep(10);
            }
            check(answered.get(), "Input answer");
            finished(player);
            check(emitted.subList(beforeInput, emitted.size()).equals(List.of(69, 69)), "Input did not control repetition");
            edt(() -> {
                ide.cargarCodigo("seccion: Editar { mientras (true) { tocar(do4); } } fin");
                workspace.reproducir.doClick();
            });
            Thread.sleep(300);
            edt(() -> ide.jtpCodigo.append("\n// editar detiene la version anterior"));
            finished(player);
            edt(() -> check(workspace.status.getText().startsWith("Modificado"), "Late callback overwrote edit status"));
            final int beforeClose = emitted.size();
            edt(() -> workspace.reproducir.doClick());
            waitFor(() -> emitted.size() > beforeClose, 5000);
            edt(() -> ide.dispose());
            finished(player);
            check(opened.get() == closed.get(), "MIDI devices leaked: " + opened + "/" + closed);
            System.out.println("REAL MIDI GUI OK: Megalovania 40 notes/rhythm; 125/250/500/1000 ms notes and rests; Swing heartbeat=" + pulses.get()
                + "; Stop handler=" + stopHandlerMs + " ms; input/cancel/restart/edit/window close; devices closed=" + closed.get() + ".");
        } finally {
            edt(() -> {
                if (heartbeat != null) heartbeat.stop();
                for (Window w : Window.getWindows()) w.dispose();
            });
            player.close();
        }
        System.exit(0);
    }

    private static void timing(int expected, long start, long end, String message) {
        long elapsed = TimeUnit.NANOSECONDS.toMillis(end - start);
        check(elapsed >= expected - 8 && elapsed <= expected + 250, message + ": " + elapsed + " ms, expected " + expected);
    }
}
