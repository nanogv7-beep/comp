package comp;

import java.io.PrintWriter;
import java.util.*;

/** 8086 timing support, emitted only when a program uses the 2.1 rhythm operations. */
final class RitmoASM {
    final boolean activo;
    private final String prefijo;
    private final String bpm;
    private final String ms;

    RitmoASM(List<Cuarteto> codigo) {
        activo = codigo.stream().anyMatch(RitmoMusical::usaRitmo);
        List<String> nombres = new ArrayList<>();
        for (Cuarteto q : codigo) for (String s : new String[]{q.arg1, q.arg2, q.resultado})
            if (s != null) nombres.add(s.toUpperCase(Locale.ROOT));
        String candidato = "__NS21_";
        for (int n = 1; contienePrefijo(nombres, candidato); n++) candidato = "__NS21_" + n + "_";
        prefijo = candidato;
        bpm = prefijo + "BPM";
        ms = prefijo + "MS";
    }

    private static boolean contienePrefijo(List<String> nombres, String prefijo) {
        return nombres.stream().anyMatch(n -> n.startsWith(prefijo));
    }

    void datos(PrintWriter w) {
        if (!activo) return;
        w.println("    " + bpm + " DW " + RitmoMusical.BPM_PREDETERMINADO);
        w.println("    " + ms + " DW " + RitmoMusical.DURACION_PREDETERMINADA_MS);
        w.println("    " + prefijo + "MSG_VAL DB 'Error: tempo, figura o duracion fuera de rango.', 13, 10, '$'");
        w.println("    " + prefijo + "MSG_BIOS DB 'Error: BIOS INT 15h/AH=86h no disponible.', 13, 10, '$'");
    }

    private void rango(PrintWriter w, int minimo, int maximo, String sufijo) {
        // Conditional jumps are always local: valid even on a strict 8086 assembler.
        String inferior = prefijo + "MIN" + sufijo, superior = prefijo + "MAX" + sufijo;
        w.println("    CMP AX, " + minimo);
        w.println("    JGE " + inferior);
        w.println("    JMP " + prefijo + "ERROR_VAL");
        w.println(inferior + ":");
        w.println("    CMP AX, " + maximo);
        w.println("    JLE " + superior);
        w.println("    JMP " + prefijo + "ERROR_VAL");
        w.println(superior + ":");
    }

    void duracion(PrintWriter w, String operando, String sufijo) {
        if (!activo) return;
        w.println("    MOV AX, " + (operando == null || operando.isEmpty() ? RitmoMusical.DURACION_PREDETERMINADA_MS : operando));
        rango(w, 1, RitmoMusical.DURACION_MAXIMA_MS, sufijo);
        w.println("    MOV " + ms + ", AX");
    }

    void tempo(PrintWriter w, String operando, String sufijo) {
        w.println("    MOV AX, " + operando);
        rango(w, RitmoMusical.BPM_MINIMO, RitmoMusical.BPM_MAXIMO, sufijo);
        w.println("    MOV " + bpm + ", AX");
    }

    void figura(PrintWriter w, String unidades, String destino, String sufijo) {
        String valido = prefijo + "FIG_OK" + sufijo;
        w.println("    MOV AX, " + unidades);
        for (int valor : new int[]{1, 2, 4, 8, 16}) {
            w.println("    CMP AX, " + valor);
            w.println("    JE " + valido);
        }
        w.println("    JMP " + prefijo + "ERROR_VAL");
        w.println(valido + ":");
        w.println("    MOV BX, AX");
        w.println("    MOV AX, 15000");
        w.println("    MUL BX              ; DX:AX = 15000 * unidades");
        w.println("    MOV BX, " + bpm);
        w.println("    SHR BX, 1");
        w.println("    ADD AX, BX          ; redondear al milisegundo mas cercano");
        w.println("    ADC DX, 0");
        w.println("    DIV WORD PTR " + bpm);
        w.println("    MOV " + destino + ", AX");
    }

    void saltoCondicional(PrintWriter w, String condicion, String destino, String sufijo) {
        String seguir = prefijo + "SIGUE" + sufijo;
        w.println("    " + (condicion.equals("IF_FALSE") ? "JNE " : "JE ") + seguir);
        w.println("    JMP " + destino);
        w.println(seguir + ":");
    }

    void retardo(PrintWriter w) {
        w.println("; RETARDO: milisegundos -> CX:DX de microsegundos, sin truncar a 16 bits");
        w.println("RETARDO PROC");
        for (String r : new String[]{"AX", "BX", "CX", "DX"}) w.println("    PUSH " + r);
        w.println("    MOV AX, " + ms);
        w.println("    MOV BX, 1000");
        w.println("    MUL BX");
        w.println("    MOV CX, DX");
        w.println("    MOV DX, AX");
        w.println("    MOV AH, 86h");
        w.println("    INT 15h");
        w.println("    JNC " + prefijo + "WAIT_OK");
        w.println("    JMP " + prefijo + "ERROR_BIOS");
        w.println(prefijo + "WAIT_OK:");
        for (String r : new String[]{"DX", "CX", "BX", "AX"}) w.println("    POP " + r);
        w.println("    RET");
        w.println("RETARDO ENDP\n");
        w.println(prefijo + "ERROR_VAL:");
        w.println("    LEA DX, " + prefijo + "MSG_VAL");
        w.println("    JMP " + prefijo + "ERROR_FIN");
        w.println(prefijo + "ERROR_BIOS:");
        w.println("    LEA DX, " + prefijo + "MSG_BIOS");
        w.println(prefijo + "ERROR_FIN:");
        w.println("    IN AL, 61h");
        w.println("    AND AL, 0FCh        ; apagar siempre el PC Speaker antes de salir");
        w.println("    OUT 61h, AL");
        w.println("    MOV AH, 09h");
        w.println("    INT 21h");
        w.println("    MOV AX, 4C01h");
        w.println("    INT 21h\n");
    }
}
