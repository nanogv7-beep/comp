package comp;

import java.awt.event.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.swing.*;

/** Nonmodal input: the MIDI worker waits, while Swing and Stop remain available. */
final class EntradaReproduccion implements AutoCloseable {
    private final JFrame owner;
    private final AtomicBoolean cancelada = new AtomicBoolean();
    private JDialog dialogo; // EDT only

    EntradaReproduccion(JFrame owner) { this.owner = owner; }

    String leer(String mensaje) throws Exception {
        CompletableFuture<String> respuesta = new CompletableFuture<>();
        SwingUtilities.invokeLater(() -> {
            if (cancelada.get() || respuesta.isDone()) return;
            JOptionPane pane = new JOptionPane(mensaje, JOptionPane.QUESTION_MESSAGE, JOptionPane.OK_CANCEL_OPTION);
            pane.setWantsInput(true);
            pane.setInitialSelectionValue("0");
            JDialog ventana = pane.createDialog(owner, "NotaScript · leer()");
            dialogo = ventana;
            ventana.setModal(false);
            ventana.setDefaultCloseOperation(JDialog.DISPOSE_ON_CLOSE);
            pane.addPropertyChangeListener(JOptionPane.VALUE_PROPERTY, event -> {
                Object value = pane.getValue();
                if (Integer.valueOf(JOptionPane.OK_OPTION).equals(value)) {
                    respuesta.complete(String.valueOf(pane.getInputValue()));
                    ventana.dispose();
                } else if (value != JOptionPane.UNINITIALIZED_VALUE) {
                    respuesta.completeExceptionally(new InterruptedException());
                    ventana.dispose();
                }
            });
            ventana.addWindowListener(new WindowAdapter() {
                @Override public void windowClosed(WindowEvent e) {
                    respuesta.completeExceptionally(new InterruptedException());
                    if (dialogo == ventana) dialogo = null;
                }
            });
            ventana.setVisible(true);
        });
        try { return respuesta.get(); }
        catch (ExecutionException ex) {
            if (ex.getCause() instanceof Exception) throw (Exception) ex.getCause();
            throw ex;
        } finally {
            respuesta.cancel(false);
            SwingUtilities.invokeLater(() -> { if (dialogo != null) dialogo.dispose(); });
        }
    }

    @Override public void close() {
        cancelada.set(true);
        Runnable cerrar = () -> { if (dialogo != null) dialogo.dispose(); };
        if (SwingUtilities.isEventDispatchThread()) cerrar.run();
        else SwingUtilities.invokeLater(cerrar);
    }
}
