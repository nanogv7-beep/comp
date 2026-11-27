; ==========================================
; CODIGO OBJETO GENERADO POR NOTASCRIPT
; COMPILADOR PARA 8086 (DOSBOX / PC SPEAKER)
; ==========================================

.MODEL SMALL
.STACK 100h
.DATA
    n_sol4 DW 0  ; Variable o temporal
    n_fa4 DW 0  ; Variable o temporal
    n_do4 DW 0  ; Variable o temporal
    n_la4 DW 0  ; Variable o temporal
    n_si3 DW 0  ; Variable o temporal
    n_re5 DW 0  ; Variable o temporal
    n_lab4 DW 0  ; Variable o temporal
    n_re4 DW 0  ; Variable o temporal
    n_sib3 DW 0  ; Variable o temporal
    msg1 DB "MEGALOVANIA - intro breve / NotaScript", '$'
    inBufLen DB 31
    inBufCnt DB 0
    inBufData DB 31 DUP(0)

.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX

    ; Instrucción: = 294  n_re4
    MOV AX, 294
    MOV n_re4, AX

    ; Instrucción: = 587  n_re5
    MOV AX, 587
    MOV n_re5, AX

    ; Instrucción: = 440  n_la4
    MOV AX, 440
    MOV n_la4, AX

    ; Instrucción: = 415  n_lab4
    MOV AX, 415
    MOV n_lab4, AX

    ; Instrucción: = 392  n_sol4
    MOV AX, 392
    MOV n_sol4, AX

    ; Instrucción: = 349  n_fa4
    MOV AX, 349
    MOV n_fa4, AX

    ; Instrucción: = 262  n_do4
    MOV AX, 262
    MOV n_do4, AX

    ; Instrucción: = 247  n_si3
    MOV AX, 247
    MOV n_si3, AX

    ; Instrucción: = 233  n_sib3
    MOV AX, 233
    MOV n_sib3, AX

    ; Instrucción: MOSTRAR "MEGALOVANIA - intro breve / NotaScript"  
    LEA DX, msg1
    MOV AH, 09h
    INT 21h

    ; Instrucción: TOCAR 294  
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 294  
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 587  
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 440  
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 415  
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 294  
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 262  
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 262  
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 587  
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 440  
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 415  
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 294  
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 247  
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 247  
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 587  
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 440  
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 415  
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 294  
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 233  
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 233  
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 587  
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 440  
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 415  
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 294  
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 349  
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR 392  
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO   
    CALL RUTINA_SILENCIO

    ; SALIR A DOS
    MOV AX, 4C00h
    INT 21h

; ==========================================
; SUBRUTINAS DE SONIDO PARA PC SPEAKER (DOSBOX)
; ==========================================
RUTINA_SONIDO PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    ; Verificar frecuencia minima (>= 40 Hz evita overflow en DIV)
    CMP CX, 28h
    JB FIN_SONIDO
    ; Calcular divisor del PIT: 1193180 / CX
    ; 1193180 = 0x001234DC -> DX:AX
    MOV BX, CX
    MOV DX, 0012h
    MOV AX, 34DCh
    DIV BX              ; AX = divisor
    ; Programar PIT canal 2: modo 3 (onda cuadrada), LSB+MSB
    MOV BX, AX
    MOV AL, 0B6h
    OUT 43h, AL
    MOV AL, BL
    OUT 42h, AL         ; Divisor: parte baja
    MOV AL, BH
    OUT 42h, AL         ; Divisor: parte alta
    ; Activar la bocina (puerto 61h bits 0 y 1)
    IN AL, 61h
    OR AL, 03h
    OUT 61h, AL
    ; Esperar duracion de la nota
    CALL RETARDO
    ; Desactivar la bocina
    IN AL, 61h
    AND AL, 0FCh
    OUT 61h, AL
FIN_SONIDO:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
RUTINA_SONIDO ENDP

RUTINA_SILENCIO PROC
    PUSH AX
    ; Asegurarse de que la bocina este apagada
    IN AL, 61h
    AND AL, 0FCh
    OUT 61h, AL
    CALL RETARDO
    POP AX
    RET
RUTINA_SILENCIO ENDP

RETARDO PROC
    PUSH AX
    PUSH CX
    PUSH DX
    MOV AH, 86h         ; BIOS Wait
    MOV CX, 0003h       ; ~250 ms = 250000 us = 0x0003D090h
    MOV DX, 0D090h
    INT 15h
    POP DX
    POP CX
    POP AX
    RET
RETARDO ENDP

IMPRIMIR_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV BX, 10
    MOV CX, 0
    TEST AX, AX
    JNS IMPNUM_POS
    PUSH AX
    MOV DL, '-'
    MOV AH, 02h
    INT 21h
    POP AX
    NEG AX
IMPNUM_POS:
    CMP AX, 0
    JNZ IMPNUM_EXTRAE
    PUSH AX
    INC CX
    JMP IMPNUM_IMPRIME
IMPNUM_EXTRAE:
    CMP AX, 0
    JZ IMPNUM_IMPRIME
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    JMP IMPNUM_EXTRAE
IMPNUM_IMPRIME:
    CMP CX, 0
    JZ IMPNUM_FIN
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    DEC CX
    JMP IMPNUM_IMPRIME
IMPNUM_FIN:
    MOV DL, 13
    MOV AH, 02h
    INT 21h
    MOV DL, 10
    MOV AH, 02h
    INT 21h
    POP DX
    POP CX
    POP BX
    POP AX
    RET
IMPRIMIR_NUM ENDP

END INICIO
