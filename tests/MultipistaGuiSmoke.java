package comp;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
import javax.imageio.ImageIO;
import javax.swing.*;

/** Internal Java Sound synthesizer + real Swing + one Sequencer, no hardware MIDI devices. */
public class MultipistaGuiSmoke {
    private static IDE ide;
    private static NotaScriptWorkspace workspace;
    private static void edt(Runnable action) throws Exception { SwingUtilities.invokeAndWait(action); }
    private static void check(boolean ok,String text) { MidiChecks.check(ok,text); }
    private static void waitFor(java.util.function.BooleanSupplier condition,int ms) throws Exception {
        long end=System.nanoTime()+TimeUnit.MILLISECONDS.toNanos(ms);
        while(!condition.getAsBoolean() && System.nanoTime()<end) Thread.sleep(10);
        check(condition.getAsBoolean(),"Timeout in real multitrack GUI test");
    }
    public static void main(String[] args) throws Exception {
        Path root=Path.of(args[0]);
        MultipistaChecks.SalidaAuditable audit=new MultipistaChecks.SalidaAuditable();
        AtomicInteger opened=new AtomicInteger(),closed=new AtomicInteger(),pulses=new AtomicInteger();
        javax.swing.Timer[] pulse={null};
        ReproductorMidi player=new ReproductorMidi(()->{
            ReproductorMidi.Salida real=new ReproductorMidi.SalidaJavaSound(); opened.incrementAndGet(); audit.cerrada=false;
            return new ReproductorMidi.Salida(){
                public void iniciarNota(int n){iniciarNota(0,n);}
                public void terminarNota(int n){terminarNota(0,n);}
                public void iniciarNota(int c,int n){audit.iniciarNota(c,n);real.iniciarNota(c,n);}
                public void terminarNota(int c,int n){audit.terminarNota(c,n);real.terminarNota(c,n);}
                public void instrumento(int c,int p){audit.instrumento(c,p);real.instrumento(c,p);}
                public void controlador(int c,int k,int v){audit.controlador(c,k,v);real.controlador(c,k,v);}
                public void apagar(){audit.apagar();real.apagar();}
                public void close(){try{real.close();}finally{audit.close();closed.incrementAndGet();}}
            };
        });
        try {
            String demo=Files.readString(root.resolve("MultipistaDemo.ns"));
            Path asm=Path.of("NotaScript_Output.asm"); Files.writeString(asm,"ASM preserved sentinel");
            edt(()->{
                NotaScriptTheme.install();ide=new IDE(player);workspace=(NotaScriptWorkspace)ide.getContentPane();ide.setVisible(true);
                pulse[0]=new javax.swing.Timer(25,e->pulses.incrementAndGet());pulse[0].start();ide.cargarCodigo(demo);
                try {
                    var compile=IDE.class.getDeclaredMethod("compilarPrograma",boolean.class);compile.setAccessible(true);compile.invoke(ide,true);
                    check(workspace.status.getText().contains("requiere MIDI"),"ASM-specific diagnostic");
                    var parser=IDE.class.getDeclaredField("parserCompilado");parser.setAccessible(true);check(parser.get(ide)!=null,"ASM diagnostic discarded valid compilation");
                } catch(Exception ex){throw new RuntimeException(ex);}
                workspace.reproducir.doClick();
            });
            waitFor(()->audit.on.size()>=5,5000);
            edt(()->{
                BufferedImage img=new BufferedImage(ide.getWidth(),ide.getHeight(),BufferedImage.TYPE_INT_RGB);Graphics2D g=img.createGraphics();ide.paint(g);g.dispose();
                try{ImageIO.write(img,"png",Path.of("notascript-2.2.png").toFile());}catch(Exception ex){throw new RuntimeException(ex);}
            });
            waitFor(()->!player.estaReproduciendo(),8000);edt(()->{});
            check(audit.on.size()==22,"All three tracks/chords played: "+audit.on.size());
            check(audit.programas.get(0)==0 && audit.programas.get(1)==33 && audit.programas.get(2)==48,"Three real PROGRAM_CHANGE values");
            long start=audit.on.get(0).tiempo();
            check(audit.on.subList(0,5).stream().allMatch(n->TimeUnit.NANOSECONDS.toMillis(n.tiempo()-start)<50),"Simultaneous start across tracks");
            check(pulses.get()>100,"Swing blocked");
            check(audit.sonando.isEmpty() && Files.readString(asm).equals("ASM preserved sentinel"),"Natural finish/ASM preservation");
            int before=audit.on.size();
            edt(()->{
                ide.cargarCodigo("seccion: Largo { pista una instrumento piano { acorde(do4,mi4,sol4,30000); } pista dos instrumento bajo { tocar(do2,30000); } } fin");
                workspace.reproducir.doClick();
            });
            waitFor(()->audit.on.size()>=before+4,5000);long stop=System.nanoTime();edt(()->workspace.detener.doClick(0));
            long stopMs=TimeUnit.NANOSECONDS.toMillis(System.nanoTime()-stop);
            waitFor(()->!player.estaReproduciendo(),2000);edt(()->{});int total=audit.on.size();Thread.sleep(50);
            check(stopMs<250 && audit.sonando.isEmpty() && total==audit.on.size(),"Immediate Stop / no sustained or late notes");
            check(opened.get()==closed.get(),"Leaked synthesizer resources");
            System.out.println("REAL MULTIPISTA GUI OK: 3 instruments, 22 notes, chords, parallel start, responsive Swing="+pulses.get()+", Stop="+stopMs+"ms, resources closed="+closed.get()+", ASM protected.");
        } finally {
            edt(()->{if(pulse[0]!=null)pulse[0].stop();for(Window w:Window.getWindows())w.dispose();});player.close();
        }
        System.exit(0);
    }
}
