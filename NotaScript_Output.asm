; ==========================================
; CODIGO OBJETO GENERADO POR NOTASCRIPT
; COMPILADOR PARA 8086 (DOSBOX / PC SPEAKER)
; ==========================================

.MODEL SMALL
.STACK 100h
.DATA
    __NS21_BPM DW 120
    __NS21_MS DW 250
    __NS21_MSG_VAL DB 'Error: tempo, figura o duracion fuera de rango.', 13, 10, '$'
    __NS21_MSG_BIOS DB 'Error: BIOS INT 15h/AH=86h no disponible.', 13, 10, '$'
    t1 DW 0  ; Variable o temporal
    inBufLen DB 31
    inBufCnt DB 0
    inBufData DB 31 DUP(0)

.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX

    ; Instrucción: TEMPO 230  
    MOV AX, 230
    CMP AX, 20
    JGE __NS21_MIN_1
    JMP __NS21_ERROR_VAL
__NS21_MIN_1:
    CMP AX, 400
    JLE __NS21_MAX_1
    JMP __NS21_ERROR_VAL
__NS21_MAX_1:
    MOV __NS21_BPM, AX

    ; Instrucción: DURACION_FIGURA 4  t1
    MOV AX, 4
    CMP AX, 1
    JE __NS21_FIG_OK_2
    CMP AX, 2
    JE __NS21_FIG_OK_2
    CMP AX, 4
    JE __NS21_FIG_OK_2
    CMP AX, 8
    JE __NS21_FIG_OK_2
    CMP AX, 16
    JE __NS21_FIG_OK_2
    JMP __NS21_ERROR_VAL
__NS21_FIG_OK_2:
    MOV BX, AX
    MOV AX, 15000
    MUL BX              ; DX:AX = 15000 * unidades
    MOV BX, __NS21_BPM
    SHR BX, 1
    ADD AX, BX          ; redondear al milisegundo mas cercano
    ADC DX, 0
    DIV WORD PTR __NS21_BPM
    MOV t1, AX

    ; Instrucción: SILENCIO  t1 
    MOV AX, t1
    CMP AX, 1
    JGE __NS21_MIN_3
    JMP __NS21_ERROR_VAL
__NS21_MIN_3:
    CMP AX, 30000
    JLE __NS21_MAX_3
    JMP __NS21_ERROR_VAL
__NS21_MAX_3:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_4
    JMP __NS21_ERROR_VAL
__NS21_MIN_4:
    CMP AX, 30000
    JLE __NS21_MAX_4
    JMP __NS21_ERROR_VAL
__NS21_MAX_4:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_5
    JMP __NS21_ERROR_VAL
__NS21_MIN_5:
    CMP AX, 30000
    JLE __NS21_MAX_5
    JMP __NS21_ERROR_VAL
__NS21_MAX_5:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_6
    JMP __NS21_ERROR_VAL
__NS21_MIN_6:
    CMP AX, 30000
    JLE __NS21_MAX_6
    JMP __NS21_ERROR_VAL
__NS21_MAX_6:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_7
    JMP __NS21_ERROR_VAL
__NS21_MIN_7:
    CMP AX, 30000
    JLE __NS21_MAX_7
    JMP __NS21_ERROR_VAL
__NS21_MAX_7:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_8
    JMP __NS21_ERROR_VAL
__NS21_MIN_8:
    CMP AX, 30000
    JLE __NS21_MAX_8
    JMP __NS21_ERROR_VAL
__NS21_MAX_8:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_9
    JMP __NS21_ERROR_VAL
__NS21_MIN_9:
    CMP AX, 30000
    JLE __NS21_MAX_9
    JMP __NS21_ERROR_VAL
__NS21_MAX_9:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_10
    JMP __NS21_ERROR_VAL
__NS21_MIN_10:
    CMP AX, 30000
    JLE __NS21_MAX_10
    JMP __NS21_ERROR_VAL
__NS21_MAX_10:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_11
    JMP __NS21_ERROR_VAL
__NS21_MIN_11:
    CMP AX, 30000
    JLE __NS21_MAX_11
    JMP __NS21_ERROR_VAL
__NS21_MAX_11:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_12
    JMP __NS21_ERROR_VAL
__NS21_MIN_12:
    CMP AX, 30000
    JLE __NS21_MAX_12
    JMP __NS21_ERROR_VAL
__NS21_MAX_12:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_13
    JMP __NS21_ERROR_VAL
__NS21_MIN_13:
    CMP AX, 30000
    JLE __NS21_MAX_13
    JMP __NS21_ERROR_VAL
__NS21_MAX_13:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_14
    JMP __NS21_ERROR_VAL
__NS21_MIN_14:
    CMP AX, 30000
    JLE __NS21_MAX_14
    JMP __NS21_ERROR_VAL
__NS21_MAX_14:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_15
    JMP __NS21_ERROR_VAL
__NS21_MIN_15:
    CMP AX, 30000
    JLE __NS21_MAX_15
    JMP __NS21_ERROR_VAL
__NS21_MAX_15:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_16
    JMP __NS21_ERROR_VAL
__NS21_MIN_16:
    CMP AX, 30000
    JLE __NS21_MAX_16
    JMP __NS21_ERROR_VAL
__NS21_MAX_16:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_17
    JMP __NS21_ERROR_VAL
__NS21_MIN_17:
    CMP AX, 30000
    JLE __NS21_MAX_17
    JMP __NS21_ERROR_VAL
__NS21_MAX_17:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_18
    JMP __NS21_ERROR_VAL
__NS21_MIN_18:
    CMP AX, 30000
    JLE __NS21_MAX_18
    JMP __NS21_ERROR_VAL
__NS21_MAX_18:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_19
    JMP __NS21_ERROR_VAL
__NS21_MIN_19:
    CMP AX, 30000
    JLE __NS21_MAX_19
    JMP __NS21_ERROR_VAL
__NS21_MAX_19:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_20
    JMP __NS21_ERROR_VAL
__NS21_MIN_20:
    CMP AX, 30000
    JLE __NS21_MAX_20
    JMP __NS21_ERROR_VAL
__NS21_MAX_20:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_21
    JMP __NS21_ERROR_VAL
__NS21_MIN_21:
    CMP AX, 30000
    JLE __NS21_MAX_21
    JMP __NS21_ERROR_VAL
__NS21_MAX_21:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_22
    JMP __NS21_ERROR_VAL
__NS21_MIN_22:
    CMP AX, 30000
    JLE __NS21_MAX_22
    JMP __NS21_ERROR_VAL
__NS21_MAX_22:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_23
    JMP __NS21_ERROR_VAL
__NS21_MIN_23:
    CMP AX, 30000
    JLE __NS21_MAX_23
    JMP __NS21_ERROR_VAL
__NS21_MAX_23:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_24
    JMP __NS21_ERROR_VAL
__NS21_MIN_24:
    CMP AX, 30000
    JLE __NS21_MAX_24
    JMP __NS21_ERROR_VAL
__NS21_MAX_24:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_25
    JMP __NS21_ERROR_VAL
__NS21_MIN_25:
    CMP AX, 30000
    JLE __NS21_MAX_25
    JMP __NS21_ERROR_VAL
__NS21_MAX_25:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_26
    JMP __NS21_ERROR_VAL
__NS21_MIN_26:
    CMP AX, 30000
    JLE __NS21_MAX_26
    JMP __NS21_ERROR_VAL
__NS21_MAX_26:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_27
    JMP __NS21_ERROR_VAL
__NS21_MIN_27:
    CMP AX, 30000
    JLE __NS21_MAX_27
    JMP __NS21_ERROR_VAL
__NS21_MAX_27:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_28
    JMP __NS21_ERROR_VAL
__NS21_MIN_28:
    CMP AX, 30000
    JLE __NS21_MAX_28
    JMP __NS21_ERROR_VAL
__NS21_MAX_28:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_29
    JMP __NS21_ERROR_VAL
__NS21_MIN_29:
    CMP AX, 30000
    JLE __NS21_MAX_29
    JMP __NS21_ERROR_VAL
__NS21_MAX_29:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_30
    JMP __NS21_ERROR_VAL
__NS21_MIN_30:
    CMP AX, 30000
    JLE __NS21_MAX_30
    JMP __NS21_ERROR_VAL
__NS21_MAX_30:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_31
    JMP __NS21_ERROR_VAL
__NS21_MIN_31:
    CMP AX, 30000
    JLE __NS21_MAX_31
    JMP __NS21_ERROR_VAL
__NS21_MAX_31:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_32
    JMP __NS21_ERROR_VAL
__NS21_MIN_32:
    CMP AX, 30000
    JLE __NS21_MAX_32
    JMP __NS21_ERROR_VAL
__NS21_MAX_32:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_33
    JMP __NS21_ERROR_VAL
__NS21_MIN_33:
    CMP AX, 30000
    JLE __NS21_MAX_33
    JMP __NS21_ERROR_VAL
__NS21_MAX_33:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#3 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_34
    JMP __NS21_ERROR_VAL
__NS21_MIN_34:
    CMP AX, 30000
    JLE __NS21_MAX_34
    JMP __NS21_ERROR_VAL
__NS21_MAX_34:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#3 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_35
    JMP __NS21_ERROR_VAL
__NS21_MIN_35:
    CMP AX, 30000
    JLE __NS21_MAX_35
    JMP __NS21_ERROR_VAL
__NS21_MAX_35:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_36
    JMP __NS21_ERROR_VAL
__NS21_MIN_36:
    CMP AX, 30000
    JLE __NS21_MAX_36
    JMP __NS21_ERROR_VAL
__NS21_MAX_36:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_37
    JMP __NS21_ERROR_VAL
__NS21_MIN_37:
    CMP AX, 30000
    JLE __NS21_MAX_37
    JMP __NS21_ERROR_VAL
__NS21_MAX_37:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_38
    JMP __NS21_ERROR_VAL
__NS21_MIN_38:
    CMP AX, 30000
    JLE __NS21_MAX_38
    JMP __NS21_ERROR_VAL
__NS21_MAX_38:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_39
    JMP __NS21_ERROR_VAL
__NS21_MIN_39:
    CMP AX, 30000
    JLE __NS21_MAX_39
    JMP __NS21_ERROR_VAL
__NS21_MAX_39:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_40
    JMP __NS21_ERROR_VAL
__NS21_MIN_40:
    CMP AX, 30000
    JLE __NS21_MAX_40
    JMP __NS21_ERROR_VAL
__NS21_MAX_40:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_41
    JMP __NS21_ERROR_VAL
__NS21_MIN_41:
    CMP AX, 30000
    JLE __NS21_MAX_41
    JMP __NS21_ERROR_VAL
__NS21_MAX_41:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_42
    JMP __NS21_ERROR_VAL
__NS21_MIN_42:
    CMP AX, 30000
    JLE __NS21_MAX_42
    JMP __NS21_ERROR_VAL
__NS21_MAX_42:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_43
    JMP __NS21_ERROR_VAL
__NS21_MIN_43:
    CMP AX, 30000
    JLE __NS21_MAX_43
    JMP __NS21_ERROR_VAL
__NS21_MAX_43:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_44
    JMP __NS21_ERROR_VAL
__NS21_MIN_44:
    CMP AX, 30000
    JLE __NS21_MAX_44
    JMP __NS21_ERROR_VAL
__NS21_MAX_44:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_45
    JMP __NS21_ERROR_VAL
__NS21_MIN_45:
    CMP AX, 30000
    JLE __NS21_MAX_45
    JMP __NS21_ERROR_VAL
__NS21_MAX_45:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_46
    JMP __NS21_ERROR_VAL
__NS21_MIN_46:
    CMP AX, 30000
    JLE __NS21_MAX_46
    JMP __NS21_ERROR_VAL
__NS21_MAX_46:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_47
    JMP __NS21_ERROR_VAL
__NS21_MIN_47:
    CMP AX, 30000
    JLE __NS21_MAX_47
    JMP __NS21_ERROR_VAL
__NS21_MAX_47:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_48
    JMP __NS21_ERROR_VAL
__NS21_MIN_48:
    CMP AX, 30000
    JLE __NS21_MAX_48
    JMP __NS21_ERROR_VAL
__NS21_MAX_48:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_49
    JMP __NS21_ERROR_VAL
__NS21_MIN_49:
    CMP AX, 30000
    JLE __NS21_MAX_49
    JMP __NS21_ERROR_VAL
__NS21_MAX_49:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_50
    JMP __NS21_ERROR_VAL
__NS21_MIN_50:
    CMP AX, 30000
    JLE __NS21_MAX_50
    JMP __NS21_ERROR_VAL
__NS21_MAX_50:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_51
    JMP __NS21_ERROR_VAL
__NS21_MIN_51:
    CMP AX, 30000
    JLE __NS21_MAX_51
    JMP __NS21_ERROR_VAL
__NS21_MAX_51:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_52
    JMP __NS21_ERROR_VAL
__NS21_MIN_52:
    CMP AX, 30000
    JLE __NS21_MAX_52
    JMP __NS21_ERROR_VAL
__NS21_MAX_52:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_53
    JMP __NS21_ERROR_VAL
__NS21_MIN_53:
    CMP AX, 30000
    JLE __NS21_MAX_53
    JMP __NS21_ERROR_VAL
__NS21_MAX_53:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_54
    JMP __NS21_ERROR_VAL
__NS21_MIN_54:
    CMP AX, 30000
    JLE __NS21_MAX_54
    JMP __NS21_ERROR_VAL
__NS21_MAX_54:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_55
    JMP __NS21_ERROR_VAL
__NS21_MIN_55:
    CMP AX, 30000
    JLE __NS21_MAX_55
    JMP __NS21_ERROR_VAL
__NS21_MAX_55:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_56
    JMP __NS21_ERROR_VAL
__NS21_MIN_56:
    CMP AX, 30000
    JLE __NS21_MAX_56
    JMP __NS21_ERROR_VAL
__NS21_MAX_56:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_57
    JMP __NS21_ERROR_VAL
__NS21_MIN_57:
    CMP AX, 30000
    JLE __NS21_MAX_57
    JMP __NS21_ERROR_VAL
__NS21_MAX_57:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_58
    JMP __NS21_ERROR_VAL
__NS21_MIN_58:
    CMP AX, 30000
    JLE __NS21_MAX_58
    JMP __NS21_ERROR_VAL
__NS21_MAX_58:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_59
    JMP __NS21_ERROR_VAL
__NS21_MIN_59:
    CMP AX, 30000
    JLE __NS21_MAX_59
    JMP __NS21_ERROR_VAL
__NS21_MAX_59:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_60
    JMP __NS21_ERROR_VAL
__NS21_MIN_60:
    CMP AX, 30000
    JLE __NS21_MAX_60
    JMP __NS21_ERROR_VAL
__NS21_MAX_60:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_61
    JMP __NS21_ERROR_VAL
__NS21_MIN_61:
    CMP AX, 30000
    JLE __NS21_MAX_61
    JMP __NS21_ERROR_VAL
__NS21_MAX_61:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_62
    JMP __NS21_ERROR_VAL
__NS21_MIN_62:
    CMP AX, 30000
    JLE __NS21_MAX_62
    JMP __NS21_ERROR_VAL
__NS21_MAX_62:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_63
    JMP __NS21_ERROR_VAL
__NS21_MIN_63:
    CMP AX, 30000
    JLE __NS21_MAX_63
    JMP __NS21_ERROR_VAL
__NS21_MAX_63:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_64
    JMP __NS21_ERROR_VAL
__NS21_MIN_64:
    CMP AX, 30000
    JLE __NS21_MAX_64
    JMP __NS21_ERROR_VAL
__NS21_MAX_64:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_65
    JMP __NS21_ERROR_VAL
__NS21_MIN_65:
    CMP AX, 30000
    JLE __NS21_MAX_65
    JMP __NS21_ERROR_VAL
__NS21_MAX_65:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_66
    JMP __NS21_ERROR_VAL
__NS21_MIN_66:
    CMP AX, 30000
    JLE __NS21_MAX_66
    JMP __NS21_ERROR_VAL
__NS21_MAX_66:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_67
    JMP __NS21_ERROR_VAL
__NS21_MIN_67:
    CMP AX, 30000
    JLE __NS21_MAX_67
    JMP __NS21_ERROR_VAL
__NS21_MAX_67:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_68
    JMP __NS21_ERROR_VAL
__NS21_MIN_68:
    CMP AX, 30000
    JLE __NS21_MAX_68
    JMP __NS21_ERROR_VAL
__NS21_MAX_68:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_69
    JMP __NS21_ERROR_VAL
__NS21_MIN_69:
    CMP AX, 30000
    JLE __NS21_MAX_69
    JMP __NS21_ERROR_VAL
__NS21_MAX_69:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_70
    JMP __NS21_ERROR_VAL
__NS21_MIN_70:
    CMP AX, 30000
    JLE __NS21_MAX_70
    JMP __NS21_ERROR_VAL
__NS21_MAX_70:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_71
    JMP __NS21_ERROR_VAL
__NS21_MIN_71:
    CMP AX, 30000
    JLE __NS21_MAX_71
    JMP __NS21_ERROR_VAL
__NS21_MAX_71:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_72
    JMP __NS21_ERROR_VAL
__NS21_MIN_72:
    CMP AX, 30000
    JLE __NS21_MAX_72
    JMP __NS21_ERROR_VAL
__NS21_MAX_72:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_73
    JMP __NS21_ERROR_VAL
__NS21_MIN_73:
    CMP AX, 30000
    JLE __NS21_MAX_73
    JMP __NS21_ERROR_VAL
__NS21_MAX_73:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#3 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_74
    JMP __NS21_ERROR_VAL
__NS21_MIN_74:
    CMP AX, 30000
    JLE __NS21_MAX_74
    JMP __NS21_ERROR_VAL
__NS21_MAX_74:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#3 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_75
    JMP __NS21_ERROR_VAL
__NS21_MIN_75:
    CMP AX, 30000
    JLE __NS21_MAX_75
    JMP __NS21_ERROR_VAL
__NS21_MAX_75:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_76
    JMP __NS21_ERROR_VAL
__NS21_MIN_76:
    CMP AX, 30000
    JLE __NS21_MAX_76
    JMP __NS21_ERROR_VAL
__NS21_MAX_76:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 392 
    MOV AX, 392
    CMP AX, 1
    JGE __NS21_MIN_77
    JMP __NS21_ERROR_VAL
__NS21_MIN_77:
    CMP AX, 30000
    JLE __NS21_MAX_77
    JMP __NS21_ERROR_VAL
__NS21_MAX_77:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_78
    JMP __NS21_ERROR_VAL
__NS21_MIN_78:
    CMP AX, 30000
    JLE __NS21_MAX_78
    JMP __NS21_ERROR_VAL
__NS21_MAX_78:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_79
    JMP __NS21_ERROR_VAL
__NS21_MIN_79:
    CMP AX, 30000
    JLE __NS21_MAX_79
    JMP __NS21_ERROR_VAL
__NS21_MAX_79:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_80
    JMP __NS21_ERROR_VAL
__NS21_MIN_80:
    CMP AX, 30000
    JLE __NS21_MAX_80
    JMP __NS21_ERROR_VAL
__NS21_MAX_80:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_81
    JMP __NS21_ERROR_VAL
__NS21_MIN_81:
    CMP AX, 30000
    JLE __NS21_MAX_81
    JMP __NS21_ERROR_VAL
__NS21_MAX_81:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_82
    JMP __NS21_ERROR_VAL
__NS21_MIN_82:
    CMP AX, 30000
    JLE __NS21_MAX_82
    JMP __NS21_ERROR_VAL
__NS21_MAX_82:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_83
    JMP __NS21_ERROR_VAL
__NS21_MIN_83:
    CMP AX, 30000
    JLE __NS21_MAX_83
    JMP __NS21_ERROR_VAL
__NS21_MAX_83:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_84
    JMP __NS21_ERROR_VAL
__NS21_MIN_84:
    CMP AX, 30000
    JLE __NS21_MAX_84
    JMP __NS21_ERROR_VAL
__NS21_MAX_84:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_85
    JMP __NS21_ERROR_VAL
__NS21_MIN_85:
    CMP AX, 30000
    JLE __NS21_MAX_85
    JMP __NS21_ERROR_VAL
__NS21_MAX_85:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_86
    JMP __NS21_ERROR_VAL
__NS21_MIN_86:
    CMP AX, 30000
    JLE __NS21_MAX_86
    JMP __NS21_ERROR_VAL
__NS21_MAX_86:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 392 
    MOV AX, 392
    CMP AX, 1
    JGE __NS21_MIN_87
    JMP __NS21_ERROR_VAL
__NS21_MIN_87:
    CMP AX, 30000
    JLE __NS21_MAX_87
    JMP __NS21_ERROR_VAL
__NS21_MAX_87:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_88
    JMP __NS21_ERROR_VAL
__NS21_MIN_88:
    CMP AX, 30000
    JLE __NS21_MAX_88
    JMP __NS21_ERROR_VAL
__NS21_MAX_88:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_89
    JMP __NS21_ERROR_VAL
__NS21_MIN_89:
    CMP AX, 30000
    JLE __NS21_MAX_89
    JMP __NS21_ERROR_VAL
__NS21_MAX_89:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_90
    JMP __NS21_ERROR_VAL
__NS21_MIN_90:
    CMP AX, 30000
    JLE __NS21_MAX_90
    JMP __NS21_ERROR_VAL
__NS21_MAX_90:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_91
    JMP __NS21_ERROR_VAL
__NS21_MIN_91:
    CMP AX, 30000
    JLE __NS21_MAX_91
    JMP __NS21_ERROR_VAL
__NS21_MAX_91:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_92
    JMP __NS21_ERROR_VAL
__NS21_MIN_92:
    CMP AX, 30000
    JLE __NS21_MAX_92
    JMP __NS21_ERROR_VAL
__NS21_MAX_92:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_93
    JMP __NS21_ERROR_VAL
__NS21_MIN_93:
    CMP AX, 30000
    JLE __NS21_MAX_93
    JMP __NS21_ERROR_VAL
__NS21_MAX_93:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_94
    JMP __NS21_ERROR_VAL
__NS21_MIN_94:
    CMP AX, 30000
    JLE __NS21_MAX_94
    JMP __NS21_ERROR_VAL
__NS21_MAX_94:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_95
    JMP __NS21_ERROR_VAL
__NS21_MIN_95:
    CMP AX, 30000
    JLE __NS21_MAX_95
    JMP __NS21_ERROR_VAL
__NS21_MAX_95:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_96
    JMP __NS21_ERROR_VAL
__NS21_MIN_96:
    CMP AX, 30000
    JLE __NS21_MAX_96
    JMP __NS21_ERROR_VAL
__NS21_MAX_96:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 392 
    MOV AX, 392
    CMP AX, 1
    JGE __NS21_MIN_97
    JMP __NS21_ERROR_VAL
__NS21_MIN_97:
    CMP AX, 30000
    JLE __NS21_MAX_97
    JMP __NS21_ERROR_VAL
__NS21_MAX_97:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_98
    JMP __NS21_ERROR_VAL
__NS21_MIN_98:
    CMP AX, 30000
    JLE __NS21_MAX_98
    JMP __NS21_ERROR_VAL
__NS21_MAX_98:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_99
    JMP __NS21_ERROR_VAL
__NS21_MIN_99:
    CMP AX, 30000
    JLE __NS21_MAX_99
    JMP __NS21_ERROR_VAL
__NS21_MAX_99:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_100
    JMP __NS21_ERROR_VAL
__NS21_MIN_100:
    CMP AX, 30000
    JLE __NS21_MAX_100
    JMP __NS21_ERROR_VAL
__NS21_MAX_100:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_101
    JMP __NS21_ERROR_VAL
__NS21_MIN_101:
    CMP AX, 30000
    JLE __NS21_MAX_101
    JMP __NS21_ERROR_VAL
__NS21_MAX_101:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_102
    JMP __NS21_ERROR_VAL
__NS21_MIN_102:
    CMP AX, 30000
    JLE __NS21_MAX_102
    JMP __NS21_ERROR_VAL
__NS21_MAX_102:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_103
    JMP __NS21_ERROR_VAL
__NS21_MIN_103:
    CMP AX, 30000
    JLE __NS21_MAX_103
    JMP __NS21_ERROR_VAL
__NS21_MAX_103:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_104
    JMP __NS21_ERROR_VAL
__NS21_MIN_104:
    CMP AX, 30000
    JLE __NS21_MAX_104
    JMP __NS21_ERROR_VAL
__NS21_MAX_104:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_105
    JMP __NS21_ERROR_VAL
__NS21_MIN_105:
    CMP AX, 30000
    JLE __NS21_MAX_105
    JMP __NS21_ERROR_VAL
__NS21_MAX_105:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_106
    JMP __NS21_ERROR_VAL
__NS21_MIN_106:
    CMP AX, 30000
    JLE __NS21_MAX_106
    JMP __NS21_ERROR_VAL
__NS21_MAX_106:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 392 
    MOV AX, 392
    CMP AX, 1
    JGE __NS21_MIN_107
    JMP __NS21_ERROR_VAL
__NS21_MIN_107:
    CMP AX, 30000
    JLE __NS21_MAX_107
    JMP __NS21_ERROR_VAL
__NS21_MAX_107:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_108
    JMP __NS21_ERROR_VAL
__NS21_MIN_108:
    CMP AX, 30000
    JLE __NS21_MAX_108
    JMP __NS21_ERROR_VAL
__NS21_MAX_108:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_109
    JMP __NS21_ERROR_VAL
__NS21_MIN_109:
    CMP AX, 30000
    JLE __NS21_MAX_109
    JMP __NS21_ERROR_VAL
__NS21_MAX_109:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_110
    JMP __NS21_ERROR_VAL
__NS21_MIN_110:
    CMP AX, 30000
    JLE __NS21_MAX_110
    JMP __NS21_ERROR_VAL
__NS21_MAX_110:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_111
    JMP __NS21_ERROR_VAL
__NS21_MIN_111:
    CMP AX, 30000
    JLE __NS21_MAX_111
    JMP __NS21_ERROR_VAL
__NS21_MAX_111:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_112
    JMP __NS21_ERROR_VAL
__NS21_MIN_112:
    CMP AX, 30000
    JLE __NS21_MAX_112
    JMP __NS21_ERROR_VAL
__NS21_MAX_112:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_113
    JMP __NS21_ERROR_VAL
__NS21_MIN_113:
    CMP AX, 30000
    JLE __NS21_MAX_113
    JMP __NS21_ERROR_VAL
__NS21_MAX_113:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_114
    JMP __NS21_ERROR_VAL
__NS21_MIN_114:
    CMP AX, 30000
    JLE __NS21_MAX_114
    JMP __NS21_ERROR_VAL
__NS21_MAX_114:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_115
    JMP __NS21_ERROR_VAL
__NS21_MIN_115:
    CMP AX, 30000
    JLE __NS21_MAX_115
    JMP __NS21_ERROR_VAL
__NS21_MAX_115:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_116
    JMP __NS21_ERROR_VAL
__NS21_MIN_116:
    CMP AX, 30000
    JLE __NS21_MAX_116
    JMP __NS21_ERROR_VAL
__NS21_MAX_116:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 392 
    MOV AX, 392
    CMP AX, 1
    JGE __NS21_MIN_117
    JMP __NS21_ERROR_VAL
__NS21_MIN_117:
    CMP AX, 30000
    JLE __NS21_MAX_117
    JMP __NS21_ERROR_VAL
__NS21_MAX_117:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_118
    JMP __NS21_ERROR_VAL
__NS21_MIN_118:
    CMP AX, 30000
    JLE __NS21_MAX_118
    JMP __NS21_ERROR_VAL
__NS21_MAX_118:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_119
    JMP __NS21_ERROR_VAL
__NS21_MIN_119:
    CMP AX, 30000
    JLE __NS21_MAX_119
    JMP __NS21_ERROR_VAL
__NS21_MAX_119:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_120
    JMP __NS21_ERROR_VAL
__NS21_MIN_120:
    CMP AX, 30000
    JLE __NS21_MAX_120
    JMP __NS21_ERROR_VAL
__NS21_MAX_120:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_121
    JMP __NS21_ERROR_VAL
__NS21_MIN_121:
    CMP AX, 30000
    JLE __NS21_MAX_121
    JMP __NS21_ERROR_VAL
__NS21_MAX_121:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_122
    JMP __NS21_ERROR_VAL
__NS21_MIN_122:
    CMP AX, 30000
    JLE __NS21_MAX_122
    JMP __NS21_ERROR_VAL
__NS21_MAX_122:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_123
    JMP __NS21_ERROR_VAL
__NS21_MIN_123:
    CMP AX, 30000
    JLE __NS21_MAX_123
    JMP __NS21_ERROR_VAL
__NS21_MAX_123:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_124
    JMP __NS21_ERROR_VAL
__NS21_MIN_124:
    CMP AX, 30000
    JLE __NS21_MAX_124
    JMP __NS21_ERROR_VAL
__NS21_MAX_124:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_125
    JMP __NS21_ERROR_VAL
__NS21_MIN_125:
    CMP AX, 30000
    JLE __NS21_MAX_125
    JMP __NS21_ERROR_VAL
__NS21_MAX_125:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_126
    JMP __NS21_ERROR_VAL
__NS21_MIN_126:
    CMP AX, 30000
    JLE __NS21_MAX_126
    JMP __NS21_ERROR_VAL
__NS21_MAX_126:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 392 
    MOV AX, 392
    CMP AX, 1
    JGE __NS21_MIN_127
    JMP __NS21_ERROR_VAL
__NS21_MIN_127:
    CMP AX, 30000
    JLE __NS21_MAX_127
    JMP __NS21_ERROR_VAL
__NS21_MAX_127:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_128
    JMP __NS21_ERROR_VAL
__NS21_MIN_128:
    CMP AX, 30000
    JLE __NS21_MAX_128
    JMP __NS21_ERROR_VAL
__NS21_MAX_128:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_129
    JMP __NS21_ERROR_VAL
__NS21_MIN_129:
    CMP AX, 30000
    JLE __NS21_MAX_129
    JMP __NS21_ERROR_VAL
__NS21_MAX_129:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_130
    JMP __NS21_ERROR_VAL
__NS21_MIN_130:
    CMP AX, 30000
    JLE __NS21_MAX_130
    JMP __NS21_ERROR_VAL
__NS21_MAX_130:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_131
    JMP __NS21_ERROR_VAL
__NS21_MIN_131:
    CMP AX, 30000
    JLE __NS21_MAX_131
    JMP __NS21_ERROR_VAL
__NS21_MAX_131:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_132
    JMP __NS21_ERROR_VAL
__NS21_MIN_132:
    CMP AX, 30000
    JLE __NS21_MAX_132
    JMP __NS21_ERROR_VAL
__NS21_MAX_132:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_133
    JMP __NS21_ERROR_VAL
__NS21_MIN_133:
    CMP AX, 30000
    JLE __NS21_MAX_133
    JMP __NS21_ERROR_VAL
__NS21_MAX_133:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_134
    JMP __NS21_ERROR_VAL
__NS21_MIN_134:
    CMP AX, 30000
    JLE __NS21_MAX_134
    JMP __NS21_ERROR_VAL
__NS21_MAX_134:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_135
    JMP __NS21_ERROR_VAL
__NS21_MIN_135:
    CMP AX, 30000
    JLE __NS21_MAX_135
    JMP __NS21_ERROR_VAL
__NS21_MAX_135:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_136
    JMP __NS21_ERROR_VAL
__NS21_MIN_136:
    CMP AX, 30000
    JLE __NS21_MAX_136
    JMP __NS21_ERROR_VAL
__NS21_MAX_136:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 392 
    MOV AX, 392
    CMP AX, 1
    JGE __NS21_MIN_137
    JMP __NS21_ERROR_VAL
__NS21_MIN_137:
    CMP AX, 30000
    JLE __NS21_MAX_137
    JMP __NS21_ERROR_VAL
__NS21_MAX_137:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_138
    JMP __NS21_ERROR_VAL
__NS21_MIN_138:
    CMP AX, 30000
    JLE __NS21_MAX_138
    JMP __NS21_ERROR_VAL
__NS21_MAX_138:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_139
    JMP __NS21_ERROR_VAL
__NS21_MIN_139:
    CMP AX, 30000
    JLE __NS21_MAX_139
    JMP __NS21_ERROR_VAL
__NS21_MAX_139:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_140
    JMP __NS21_ERROR_VAL
__NS21_MIN_140:
    CMP AX, 30000
    JLE __NS21_MAX_140
    JMP __NS21_ERROR_VAL
__NS21_MAX_140:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_141
    JMP __NS21_ERROR_VAL
__NS21_MIN_141:
    CMP AX, 30000
    JLE __NS21_MAX_141
    JMP __NS21_ERROR_VAL
__NS21_MAX_141:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_142
    JMP __NS21_ERROR_VAL
__NS21_MIN_142:
    CMP AX, 30000
    JLE __NS21_MAX_142
    JMP __NS21_ERROR_VAL
__NS21_MAX_142:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_143
    JMP __NS21_ERROR_VAL
__NS21_MIN_143:
    CMP AX, 30000
    JLE __NS21_MAX_143
    JMP __NS21_ERROR_VAL
__NS21_MAX_143:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_144
    JMP __NS21_ERROR_VAL
__NS21_MIN_144:
    CMP AX, 30000
    JLE __NS21_MAX_144
    JMP __NS21_ERROR_VAL
__NS21_MAX_144:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_145
    JMP __NS21_ERROR_VAL
__NS21_MIN_145:
    CMP AX, 30000
    JLE __NS21_MAX_145
    JMP __NS21_ERROR_VAL
__NS21_MAX_145:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_146
    JMP __NS21_ERROR_VAL
__NS21_MIN_146:
    CMP AX, 30000
    JLE __NS21_MAX_146
    JMP __NS21_ERROR_VAL
__NS21_MAX_146:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_147
    JMP __NS21_ERROR_VAL
__NS21_MIN_147:
    CMP AX, 30000
    JLE __NS21_MAX_147
    JMP __NS21_ERROR_VAL
__NS21_MAX_147:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_148
    JMP __NS21_ERROR_VAL
__NS21_MIN_148:
    CMP AX, 30000
    JLE __NS21_MAX_148
    JMP __NS21_ERROR_VAL
__NS21_MAX_148:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_149
    JMP __NS21_ERROR_VAL
__NS21_MIN_149:
    CMP AX, 30000
    JLE __NS21_MAX_149
    JMP __NS21_ERROR_VAL
__NS21_MAX_149:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_150
    JMP __NS21_ERROR_VAL
__NS21_MIN_150:
    CMP AX, 30000
    JLE __NS21_MAX_150
    JMP __NS21_ERROR_VAL
__NS21_MAX_150:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_151
    JMP __NS21_ERROR_VAL
__NS21_MIN_151:
    CMP AX, 30000
    JLE __NS21_MAX_151
    JMP __NS21_ERROR_VAL
__NS21_MAX_151:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_152
    JMP __NS21_ERROR_VAL
__NS21_MIN_152:
    CMP AX, 30000
    JLE __NS21_MAX_152
    JMP __NS21_ERROR_VAL
__NS21_MAX_152:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_153
    JMP __NS21_ERROR_VAL
__NS21_MIN_153:
    CMP AX, 30000
    JLE __NS21_MAX_153
    JMP __NS21_ERROR_VAL
__NS21_MAX_153:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_154
    JMP __NS21_ERROR_VAL
__NS21_MIN_154:
    CMP AX, 30000
    JLE __NS21_MAX_154
    JMP __NS21_ERROR_VAL
__NS21_MAX_154:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_155
    JMP __NS21_ERROR_VAL
__NS21_MIN_155:
    CMP AX, 30000
    JLE __NS21_MAX_155
    JMP __NS21_ERROR_VAL
__NS21_MAX_155:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_156
    JMP __NS21_ERROR_VAL
__NS21_MIN_156:
    CMP AX, 30000
    JLE __NS21_MAX_156
    JMP __NS21_ERROR_VAL
__NS21_MAX_156:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_157
    JMP __NS21_ERROR_VAL
__NS21_MIN_157:
    CMP AX, 30000
    JLE __NS21_MAX_157
    JMP __NS21_ERROR_VAL
__NS21_MAX_157:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_158
    JMP __NS21_ERROR_VAL
__NS21_MIN_158:
    CMP AX, 30000
    JLE __NS21_MAX_158
    JMP __NS21_ERROR_VAL
__NS21_MAX_158:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_159
    JMP __NS21_ERROR_VAL
__NS21_MIN_159:
    CMP AX, 30000
    JLE __NS21_MAX_159
    JMP __NS21_ERROR_VAL
__NS21_MAX_159:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_160
    JMP __NS21_ERROR_VAL
__NS21_MIN_160:
    CMP AX, 30000
    JLE __NS21_MAX_160
    JMP __NS21_ERROR_VAL
__NS21_MAX_160:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_161
    JMP __NS21_ERROR_VAL
__NS21_MIN_161:
    CMP AX, 30000
    JLE __NS21_MAX_161
    JMP __NS21_ERROR_VAL
__NS21_MAX_161:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_162
    JMP __NS21_ERROR_VAL
__NS21_MIN_162:
    CMP AX, 30000
    JLE __NS21_MAX_162
    JMP __NS21_ERROR_VAL
__NS21_MAX_162:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_163
    JMP __NS21_ERROR_VAL
__NS21_MIN_163:
    CMP AX, 30000
    JLE __NS21_MAX_163
    JMP __NS21_ERROR_VAL
__NS21_MAX_163:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_164
    JMP __NS21_ERROR_VAL
__NS21_MIN_164:
    CMP AX, 30000
    JLE __NS21_MAX_164
    JMP __NS21_ERROR_VAL
__NS21_MAX_164:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_165
    JMP __NS21_ERROR_VAL
__NS21_MIN_165:
    CMP AX, 30000
    JLE __NS21_MAX_165
    JMP __NS21_ERROR_VAL
__NS21_MAX_165:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_166
    JMP __NS21_ERROR_VAL
__NS21_MIN_166:
    CMP AX, 30000
    JLE __NS21_MAX_166
    JMP __NS21_ERROR_VAL
__NS21_MAX_166:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_167
    JMP __NS21_ERROR_VAL
__NS21_MIN_167:
    CMP AX, 30000
    JLE __NS21_MAX_167
    JMP __NS21_ERROR_VAL
__NS21_MAX_167:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_168
    JMP __NS21_ERROR_VAL
__NS21_MIN_168:
    CMP AX, 30000
    JLE __NS21_MAX_168
    JMP __NS21_ERROR_VAL
__NS21_MAX_168:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_169
    JMP __NS21_ERROR_VAL
__NS21_MIN_169:
    CMP AX, 30000
    JLE __NS21_MAX_169
    JMP __NS21_ERROR_VAL
__NS21_MAX_169:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_170
    JMP __NS21_ERROR_VAL
__NS21_MIN_170:
    CMP AX, 30000
    JLE __NS21_MAX_170
    JMP __NS21_ERROR_VAL
__NS21_MAX_170:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 652 
    MOV AX, 652
    CMP AX, 1
    JGE __NS21_MIN_171
    JMP __NS21_ERROR_VAL
__NS21_MIN_171:
    CMP AX, 30000
    JLE __NS21_MAX_171
    JMP __NS21_ERROR_VAL
__NS21_MAX_171:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_172
    JMP __NS21_ERROR_VAL
__NS21_MIN_172:
    CMP AX, 30000
    JLE __NS21_MAX_172
    JMP __NS21_ERROR_VAL
__NS21_MAX_172:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_173
    JMP __NS21_ERROR_VAL
__NS21_MIN_173:
    CMP AX, 30000
    JLE __NS21_MAX_173
    JMP __NS21_ERROR_VAL
__NS21_MAX_173:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_174
    JMP __NS21_ERROR_VAL
__NS21_MIN_174:
    CMP AX, 30000
    JLE __NS21_MAX_174
    JMP __NS21_ERROR_VAL
__NS21_MAX_174:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_175
    JMP __NS21_ERROR_VAL
__NS21_MIN_175:
    CMP AX, 30000
    JLE __NS21_MAX_175
    JMP __NS21_ERROR_VAL
__NS21_MAX_175:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_176
    JMP __NS21_ERROR_VAL
__NS21_MIN_176:
    CMP AX, 30000
    JLE __NS21_MAX_176
    JMP __NS21_ERROR_VAL
__NS21_MAX_176:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_177
    JMP __NS21_ERROR_VAL
__NS21_MIN_177:
    CMP AX, 30000
    JLE __NS21_MAX_177
    JMP __NS21_ERROR_VAL
__NS21_MAX_177:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_178
    JMP __NS21_ERROR_VAL
__NS21_MIN_178:
    CMP AX, 30000
    JLE __NS21_MAX_178
    JMP __NS21_ERROR_VAL
__NS21_MAX_178:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_179
    JMP __NS21_ERROR_VAL
__NS21_MIN_179:
    CMP AX, 30000
    JLE __NS21_MAX_179
    JMP __NS21_ERROR_VAL
__NS21_MAX_179:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_180
    JMP __NS21_ERROR_VAL
__NS21_MIN_180:
    CMP AX, 30000
    JLE __NS21_MAX_180
    JMP __NS21_ERROR_VAL
__NS21_MAX_180:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_181
    JMP __NS21_ERROR_VAL
__NS21_MIN_181:
    CMP AX, 30000
    JLE __NS21_MAX_181
    JMP __NS21_ERROR_VAL
__NS21_MAX_181:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_182
    JMP __NS21_ERROR_VAL
__NS21_MIN_182:
    CMP AX, 30000
    JLE __NS21_MAX_182
    JMP __NS21_ERROR_VAL
__NS21_MAX_182:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_183
    JMP __NS21_ERROR_VAL
__NS21_MIN_183:
    CMP AX, 30000
    JLE __NS21_MAX_183
    JMP __NS21_ERROR_VAL
__NS21_MAX_183:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_184
    JMP __NS21_ERROR_VAL
__NS21_MIN_184:
    CMP AX, 30000
    JLE __NS21_MAX_184
    JMP __NS21_ERROR_VAL
__NS21_MAX_184:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_185
    JMP __NS21_ERROR_VAL
__NS21_MIN_185:
    CMP AX, 30000
    JLE __NS21_MAX_185
    JMP __NS21_ERROR_VAL
__NS21_MAX_185:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_186
    JMP __NS21_ERROR_VAL
__NS21_MIN_186:
    CMP AX, 30000
    JLE __NS21_MAX_186
    JMP __NS21_ERROR_VAL
__NS21_MAX_186:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_187
    JMP __NS21_ERROR_VAL
__NS21_MIN_187:
    CMP AX, 30000
    JLE __NS21_MAX_187
    JMP __NS21_ERROR_VAL
__NS21_MAX_187:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_188
    JMP __NS21_ERROR_VAL
__NS21_MIN_188:
    CMP AX, 30000
    JLE __NS21_MAX_188
    JMP __NS21_ERROR_VAL
__NS21_MAX_188:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_189
    JMP __NS21_ERROR_VAL
__NS21_MIN_189:
    CMP AX, 30000
    JLE __NS21_MAX_189
    JMP __NS21_ERROR_VAL
__NS21_MAX_189:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_190
    JMP __NS21_ERROR_VAL
__NS21_MIN_190:
    CMP AX, 30000
    JLE __NS21_MAX_190
    JMP __NS21_ERROR_VAL
__NS21_MAX_190:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR LA5 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_191
    JMP __NS21_ERROR_VAL
__NS21_MIN_191:
    CMP AX, 30000
    JLE __NS21_MAX_191
    JMP __NS21_ERROR_VAL
__NS21_MAX_191:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_192
    JMP __NS21_ERROR_VAL
__NS21_MIN_192:
    CMP AX, 30000
    JLE __NS21_MAX_192
    JMP __NS21_ERROR_VAL
__NS21_MAX_192:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_193
    JMP __NS21_ERROR_VAL
__NS21_MIN_193:
    CMP AX, 30000
    JLE __NS21_MAX_193
    JMP __NS21_ERROR_VAL
__NS21_MAX_193:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_194
    JMP __NS21_ERROR_VAL
__NS21_MIN_194:
    CMP AX, 30000
    JLE __NS21_MAX_194
    JMP __NS21_ERROR_VAL
__NS21_MAX_194:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_195
    JMP __NS21_ERROR_VAL
__NS21_MIN_195:
    CMP AX, 30000
    JLE __NS21_MAX_195
    JMP __NS21_ERROR_VAL
__NS21_MAX_195:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_196
    JMP __NS21_ERROR_VAL
__NS21_MIN_196:
    CMP AX, 30000
    JLE __NS21_MAX_196
    JMP __NS21_ERROR_VAL
__NS21_MAX_196:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 1174 
    MOV AX, 1174
    CMP AX, 1
    JGE __NS21_MIN_197
    JMP __NS21_ERROR_VAL
__NS21_MIN_197:
    CMP AX, 30000
    JLE __NS21_MAX_197
    JMP __NS21_ERROR_VAL
__NS21_MAX_197:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_198
    JMP __NS21_ERROR_VAL
__NS21_MIN_198:
    CMP AX, 30000
    JLE __NS21_MAX_198
    JMP __NS21_ERROR_VAL
__NS21_MAX_198:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_199
    JMP __NS21_ERROR_VAL
__NS21_MIN_199:
    CMP AX, 30000
    JLE __NS21_MAX_199
    JMP __NS21_ERROR_VAL
__NS21_MAX_199:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR LA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_200
    JMP __NS21_ERROR_VAL
__NS21_MIN_200:
    CMP AX, 30000
    JLE __NS21_MAX_200
    JMP __NS21_ERROR_VAL
__NS21_MAX_200:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_201
    JMP __NS21_ERROR_VAL
__NS21_MIN_201:
    CMP AX, 30000
    JLE __NS21_MAX_201
    JMP __NS21_ERROR_VAL
__NS21_MAX_201:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_202
    JMP __NS21_ERROR_VAL
__NS21_MIN_202:
    CMP AX, 30000
    JLE __NS21_MAX_202
    JMP __NS21_ERROR_VAL
__NS21_MAX_202:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_203
    JMP __NS21_ERROR_VAL
__NS21_MIN_203:
    CMP AX, 30000
    JLE __NS21_MAX_203
    JMP __NS21_ERROR_VAL
__NS21_MAX_203:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_204
    JMP __NS21_ERROR_VAL
__NS21_MIN_204:
    CMP AX, 30000
    JLE __NS21_MAX_204
    JMP __NS21_ERROR_VAL
__NS21_MAX_204:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 652 
    MOV AX, 652
    CMP AX, 1
    JGE __NS21_MIN_205
    JMP __NS21_ERROR_VAL
__NS21_MIN_205:
    CMP AX, 30000
    JLE __NS21_MAX_205
    JMP __NS21_ERROR_VAL
__NS21_MAX_205:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_206
    JMP __NS21_ERROR_VAL
__NS21_MIN_206:
    CMP AX, 30000
    JLE __NS21_MAX_206
    JMP __NS21_ERROR_VAL
__NS21_MAX_206:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_207
    JMP __NS21_ERROR_VAL
__NS21_MIN_207:
    CMP AX, 30000
    JLE __NS21_MAX_207
    JMP __NS21_ERROR_VAL
__NS21_MAX_207:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR LA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_208
    JMP __NS21_ERROR_VAL
__NS21_MIN_208:
    CMP AX, 30000
    JLE __NS21_MAX_208
    JMP __NS21_ERROR_VAL
__NS21_MAX_208:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_209
    JMP __NS21_ERROR_VAL
__NS21_MIN_209:
    CMP AX, 30000
    JLE __NS21_MAX_209
    JMP __NS21_ERROR_VAL
__NS21_MAX_209:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_210
    JMP __NS21_ERROR_VAL
__NS21_MIN_210:
    CMP AX, 30000
    JLE __NS21_MAX_210
    JMP __NS21_ERROR_VAL
__NS21_MAX_210:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_211
    JMP __NS21_ERROR_VAL
__NS21_MIN_211:
    CMP AX, 30000
    JLE __NS21_MAX_211
    JMP __NS21_ERROR_VAL
__NS21_MAX_211:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_212
    JMP __NS21_ERROR_VAL
__NS21_MIN_212:
    CMP AX, 30000
    JLE __NS21_MAX_212
    JMP __NS21_ERROR_VAL
__NS21_MAX_212:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_213
    JMP __NS21_ERROR_VAL
__NS21_MIN_213:
    CMP AX, 30000
    JLE __NS21_MAX_213
    JMP __NS21_ERROR_VAL
__NS21_MAX_213:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_214
    JMP __NS21_ERROR_VAL
__NS21_MIN_214:
    CMP AX, 30000
    JLE __NS21_MAX_214
    JMP __NS21_ERROR_VAL
__NS21_MAX_214:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_215
    JMP __NS21_ERROR_VAL
__NS21_MIN_215:
    CMP AX, 30000
    JLE __NS21_MAX_215
    JMP __NS21_ERROR_VAL
__NS21_MAX_215:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_216
    JMP __NS21_ERROR_VAL
__NS21_MIN_216:
    CMP AX, 30000
    JLE __NS21_MAX_216
    JMP __NS21_ERROR_VAL
__NS21_MAX_216:
    MOV __NS21_MS, AX
    MOV CX, 1175 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_217
    JMP __NS21_ERROR_VAL
__NS21_MIN_217:
    CMP AX, 30000
    JLE __NS21_MAX_217
    JMP __NS21_ERROR_VAL
__NS21_MAX_217:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_218
    JMP __NS21_ERROR_VAL
__NS21_MIN_218:
    CMP AX, 30000
    JLE __NS21_MAX_218
    JMP __NS21_ERROR_VAL
__NS21_MAX_218:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_219
    JMP __NS21_ERROR_VAL
__NS21_MIN_219:
    CMP AX, 30000
    JLE __NS21_MAX_219
    JMP __NS21_ERROR_VAL
__NS21_MAX_219:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_220
    JMP __NS21_ERROR_VAL
__NS21_MIN_220:
    CMP AX, 30000
    JLE __NS21_MAX_220
    JMP __NS21_ERROR_VAL
__NS21_MAX_220:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_221
    JMP __NS21_ERROR_VAL
__NS21_MIN_221:
    CMP AX, 30000
    JLE __NS21_MAX_221
    JMP __NS21_ERROR_VAL
__NS21_MAX_221:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_222
    JMP __NS21_ERROR_VAL
__NS21_MIN_222:
    CMP AX, 30000
    JLE __NS21_MAX_222
    JMP __NS21_ERROR_VAL
__NS21_MAX_222:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_223
    JMP __NS21_ERROR_VAL
__NS21_MIN_223:
    CMP AX, 30000
    JLE __NS21_MAX_223
    JMP __NS21_ERROR_VAL
__NS21_MAX_223:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_224
    JMP __NS21_ERROR_VAL
__NS21_MIN_224:
    CMP AX, 30000
    JLE __NS21_MAX_224
    JMP __NS21_ERROR_VAL
__NS21_MAX_224:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_225
    JMP __NS21_ERROR_VAL
__NS21_MIN_225:
    CMP AX, 30000
    JLE __NS21_MAX_225
    JMP __NS21_ERROR_VAL
__NS21_MAX_225:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_226
    JMP __NS21_ERROR_VAL
__NS21_MIN_226:
    CMP AX, 30000
    JLE __NS21_MAX_226
    JMP __NS21_ERROR_VAL
__NS21_MAX_226:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_227
    JMP __NS21_ERROR_VAL
__NS21_MIN_227:
    CMP AX, 30000
    JLE __NS21_MAX_227
    JMP __NS21_ERROR_VAL
__NS21_MAX_227:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_228
    JMP __NS21_ERROR_VAL
__NS21_MIN_228:
    CMP AX, 30000
    JLE __NS21_MAX_228
    JMP __NS21_ERROR_VAL
__NS21_MAX_228:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 1174 
    MOV AX, 1174
    CMP AX, 1
    JGE __NS21_MIN_229
    JMP __NS21_ERROR_VAL
__NS21_MIN_229:
    CMP AX, 30000
    JLE __NS21_MAX_229
    JMP __NS21_ERROR_VAL
__NS21_MAX_229:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  1044 
    MOV AX, 1044
    CMP AX, 1
    JGE __NS21_MIN_230
    JMP __NS21_ERROR_VAL
__NS21_MIN_230:
    CMP AX, 30000
    JLE __NS21_MAX_230
    JMP __NS21_ERROR_VAL
__NS21_MAX_230:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_231
    JMP __NS21_ERROR_VAL
__NS21_MIN_231:
    CMP AX, 30000
    JLE __NS21_MAX_231
    JMP __NS21_ERROR_VAL
__NS21_MAX_231:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_232
    JMP __NS21_ERROR_VAL
__NS21_MIN_232:
    CMP AX, 30000
    JLE __NS21_MAX_232
    JMP __NS21_ERROR_VAL
__NS21_MAX_232:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_233
    JMP __NS21_ERROR_VAL
__NS21_MIN_233:
    CMP AX, 30000
    JLE __NS21_MAX_233
    JMP __NS21_ERROR_VAL
__NS21_MAX_233:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_234
    JMP __NS21_ERROR_VAL
__NS21_MIN_234:
    CMP AX, 30000
    JLE __NS21_MAX_234
    JMP __NS21_ERROR_VAL
__NS21_MAX_234:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_235
    JMP __NS21_ERROR_VAL
__NS21_MIN_235:
    CMP AX, 30000
    JLE __NS21_MAX_235
    JMP __NS21_ERROR_VAL
__NS21_MAX_235:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_236
    JMP __NS21_ERROR_VAL
__NS21_MIN_236:
    CMP AX, 30000
    JLE __NS21_MAX_236
    JMP __NS21_ERROR_VAL
__NS21_MAX_236:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_237
    JMP __NS21_ERROR_VAL
__NS21_MIN_237:
    CMP AX, 30000
    JLE __NS21_MAX_237
    JMP __NS21_ERROR_VAL
__NS21_MAX_237:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_238
    JMP __NS21_ERROR_VAL
__NS21_MIN_238:
    CMP AX, 30000
    JLE __NS21_MAX_238
    JMP __NS21_ERROR_VAL
__NS21_MAX_238:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 65 
    MOV AX, 65
    CMP AX, 1
    JGE __NS21_MIN_239
    JMP __NS21_ERROR_VAL
__NS21_MIN_239:
    CMP AX, 30000
    JLE __NS21_MAX_239
    JMP __NS21_ERROR_VAL
__NS21_MAX_239:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 65 
    MOV AX, 65
    CMP AX, 1
    JGE __NS21_MIN_240
    JMP __NS21_ERROR_VAL
__NS21_MIN_240:
    CMP AX, 30000
    JLE __NS21_MAX_240
    JMP __NS21_ERROR_VAL
__NS21_MAX_240:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 66 
    MOV AX, 66
    CMP AX, 1
    JGE __NS21_MIN_241
    JMP __NS21_ERROR_VAL
__NS21_MIN_241:
    CMP AX, 30000
    JLE __NS21_MAX_241
    JMP __NS21_ERROR_VAL
__NS21_MAX_241:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 65 
    MOV AX, 65
    CMP AX, 1
    JGE __NS21_MIN_242
    JMP __NS21_ERROR_VAL
__NS21_MIN_242:
    CMP AX, 30000
    JLE __NS21_MAX_242
    JMP __NS21_ERROR_VAL
__NS21_MAX_242:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_243
    JMP __NS21_ERROR_VAL
__NS21_MIN_243:
    CMP AX, 30000
    JLE __NS21_MAX_243
    JMP __NS21_ERROR_VAL
__NS21_MAX_243:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_244
    JMP __NS21_ERROR_VAL
__NS21_MIN_244:
    CMP AX, 30000
    JLE __NS21_MAX_244
    JMP __NS21_ERROR_VAL
__NS21_MAX_244:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR SOL5 1043 
    MOV AX, 1043
    CMP AX, 1
    JGE __NS21_MIN_245
    JMP __NS21_ERROR_VAL
__NS21_MIN_245:
    CMP AX, 30000
    JLE __NS21_MAX_245
    JMP __NS21_ERROR_VAL
__NS21_MAX_245:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_246
    JMP __NS21_ERROR_VAL
__NS21_MIN_246:
    CMP AX, 30000
    JLE __NS21_MAX_246
    JMP __NS21_ERROR_VAL
__NS21_MAX_246:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_247
    JMP __NS21_ERROR_VAL
__NS21_MIN_247:
    CMP AX, 30000
    JLE __NS21_MAX_247
    JMP __NS21_ERROR_VAL
__NS21_MAX_247:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_248
    JMP __NS21_ERROR_VAL
__NS21_MIN_248:
    CMP AX, 30000
    JLE __NS21_MAX_248
    JMP __NS21_ERROR_VAL
__NS21_MAX_248:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_249
    JMP __NS21_ERROR_VAL
__NS21_MIN_249:
    CMP AX, 30000
    JLE __NS21_MAX_249
    JMP __NS21_ERROR_VAL
__NS21_MAX_249:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_250
    JMP __NS21_ERROR_VAL
__NS21_MIN_250:
    CMP AX, 30000
    JLE __NS21_MAX_250
    JMP __NS21_ERROR_VAL
__NS21_MAX_250:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR LA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_251
    JMP __NS21_ERROR_VAL
__NS21_MIN_251:
    CMP AX, 30000
    JLE __NS21_MAX_251
    JMP __NS21_ERROR_VAL
__NS21_MAX_251:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_252
    JMP __NS21_ERROR_VAL
__NS21_MIN_252:
    CMP AX, 30000
    JLE __NS21_MAX_252
    JMP __NS21_ERROR_VAL
__NS21_MAX_252:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_253
    JMP __NS21_ERROR_VAL
__NS21_MIN_253:
    CMP AX, 30000
    JLE __NS21_MAX_253
    JMP __NS21_ERROR_VAL
__NS21_MAX_253:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_254
    JMP __NS21_ERROR_VAL
__NS21_MIN_254:
    CMP AX, 30000
    JLE __NS21_MAX_254
    JMP __NS21_ERROR_VAL
__NS21_MAX_254:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_255
    JMP __NS21_ERROR_VAL
__NS21_MIN_255:
    CMP AX, 30000
    JLE __NS21_MAX_255
    JMP __NS21_ERROR_VAL
__NS21_MAX_255:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_256
    JMP __NS21_ERROR_VAL
__NS21_MIN_256:
    CMP AX, 30000
    JLE __NS21_MAX_256
    JMP __NS21_ERROR_VAL
__NS21_MAX_256:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_257
    JMP __NS21_ERROR_VAL
__NS21_MIN_257:
    CMP AX, 30000
    JLE __NS21_MAX_257
    JMP __NS21_ERROR_VAL
__NS21_MAX_257:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_258
    JMP __NS21_ERROR_VAL
__NS21_MIN_258:
    CMP AX, 30000
    JLE __NS21_MAX_258
    JMP __NS21_ERROR_VAL
__NS21_MAX_258:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_259
    JMP __NS21_ERROR_VAL
__NS21_MIN_259:
    CMP AX, 30000
    JLE __NS21_MAX_259
    JMP __NS21_ERROR_VAL
__NS21_MAX_259:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_260
    JMP __NS21_ERROR_VAL
__NS21_MIN_260:
    CMP AX, 30000
    JLE __NS21_MAX_260
    JMP __NS21_ERROR_VAL
__NS21_MAX_260:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_261
    JMP __NS21_ERROR_VAL
__NS21_MIN_261:
    CMP AX, 30000
    JLE __NS21_MAX_261
    JMP __NS21_ERROR_VAL
__NS21_MAX_261:
    MOV __NS21_MS, AX
    MOV CX, 1109 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_262
    JMP __NS21_ERROR_VAL
__NS21_MIN_262:
    CMP AX, 30000
    JLE __NS21_MAX_262
    JMP __NS21_ERROR_VAL
__NS21_MAX_262:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_263
    JMP __NS21_ERROR_VAL
__NS21_MIN_263:
    CMP AX, 30000
    JLE __NS21_MAX_263
    JMP __NS21_ERROR_VAL
__NS21_MAX_263:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_264
    JMP __NS21_ERROR_VAL
__NS21_MIN_264:
    CMP AX, 30000
    JLE __NS21_MAX_264
    JMP __NS21_ERROR_VAL
__NS21_MAX_264:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_265
    JMP __NS21_ERROR_VAL
__NS21_MIN_265:
    CMP AX, 30000
    JLE __NS21_MAX_265
    JMP __NS21_ERROR_VAL
__NS21_MAX_265:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 1174 
    MOV AX, 1174
    CMP AX, 1
    JGE __NS21_MIN_266
    JMP __NS21_ERROR_VAL
__NS21_MIN_266:
    CMP AX, 30000
    JLE __NS21_MAX_266
    JMP __NS21_ERROR_VAL
__NS21_MAX_266:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_267
    JMP __NS21_ERROR_VAL
__NS21_MIN_267:
    CMP AX, 30000
    JLE __NS21_MAX_267
    JMP __NS21_ERROR_VAL
__NS21_MAX_267:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_268
    JMP __NS21_ERROR_VAL
__NS21_MIN_268:
    CMP AX, 30000
    JLE __NS21_MAX_268
    JMP __NS21_ERROR_VAL
__NS21_MAX_268:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_269
    JMP __NS21_ERROR_VAL
__NS21_MIN_269:
    CMP AX, 30000
    JLE __NS21_MAX_269
    JMP __NS21_ERROR_VAL
__NS21_MAX_269:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_270
    JMP __NS21_ERROR_VAL
__NS21_MIN_270:
    CMP AX, 30000
    JLE __NS21_MAX_270
    JMP __NS21_ERROR_VAL
__NS21_MAX_270:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_271
    JMP __NS21_ERROR_VAL
__NS21_MIN_271:
    CMP AX, 30000
    JLE __NS21_MAX_271
    JMP __NS21_ERROR_VAL
__NS21_MAX_271:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_272
    JMP __NS21_ERROR_VAL
__NS21_MIN_272:
    CMP AX, 30000
    JLE __NS21_MAX_272
    JMP __NS21_ERROR_VAL
__NS21_MAX_272:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_273
    JMP __NS21_ERROR_VAL
__NS21_MIN_273:
    CMP AX, 30000
    JLE __NS21_MAX_273
    JMP __NS21_ERROR_VAL
__NS21_MAX_273:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 521 
    MOV AX, 521
    CMP AX, 1
    JGE __NS21_MIN_274
    JMP __NS21_ERROR_VAL
__NS21_MIN_274:
    CMP AX, 30000
    JLE __NS21_MAX_274
    JMP __NS21_ERROR_VAL
__NS21_MAX_274:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_275
    JMP __NS21_ERROR_VAL
__NS21_MIN_275:
    CMP AX, 30000
    JLE __NS21_MAX_275
    JMP __NS21_ERROR_VAL
__NS21_MAX_275:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_276
    JMP __NS21_ERROR_VAL
__NS21_MIN_276:
    CMP AX, 30000
    JLE __NS21_MAX_276
    JMP __NS21_ERROR_VAL
__NS21_MAX_276:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 1043 
    MOV AX, 1043
    CMP AX, 1
    JGE __NS21_MIN_277
    JMP __NS21_ERROR_VAL
__NS21_MIN_277:
    CMP AX, 30000
    JLE __NS21_MAX_277
    JMP __NS21_ERROR_VAL
__NS21_MAX_277:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_278
    JMP __NS21_ERROR_VAL
__NS21_MIN_278:
    CMP AX, 30000
    JLE __NS21_MAX_278
    JMP __NS21_ERROR_VAL
__NS21_MAX_278:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_279
    JMP __NS21_ERROR_VAL
__NS21_MIN_279:
    CMP AX, 30000
    JLE __NS21_MAX_279
    JMP __NS21_ERROR_VAL
__NS21_MAX_279:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_280
    JMP __NS21_ERROR_VAL
__NS21_MIN_280:
    CMP AX, 30000
    JLE __NS21_MAX_280
    JMP __NS21_ERROR_VAL
__NS21_MAX_280:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_281
    JMP __NS21_ERROR_VAL
__NS21_MIN_281:
    CMP AX, 30000
    JLE __NS21_MAX_281
    JMP __NS21_ERROR_VAL
__NS21_MAX_281:
    MOV __NS21_MS, AX
    MOV CX, 740 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_282
    JMP __NS21_ERROR_VAL
__NS21_MIN_282:
    CMP AX, 30000
    JLE __NS21_MAX_282
    JMP __NS21_ERROR_VAL
__NS21_MAX_282:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_283
    JMP __NS21_ERROR_VAL
__NS21_MIN_283:
    CMP AX, 30000
    JLE __NS21_MAX_283
    JMP __NS21_ERROR_VAL
__NS21_MAX_283:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_284
    JMP __NS21_ERROR_VAL
__NS21_MIN_284:
    CMP AX, 30000
    JLE __NS21_MAX_284
    JMP __NS21_ERROR_VAL
__NS21_MAX_284:
    MOV __NS21_MS, AX
    MOV CX, 622 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_285
    JMP __NS21_ERROR_VAL
__NS21_MIN_285:
    CMP AX, 30000
    JLE __NS21_MAX_285
    JMP __NS21_ERROR_VAL
__NS21_MAX_285:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 913 
    MOV AX, 913
    CMP AX, 1
    JGE __NS21_MIN_286
    JMP __NS21_ERROR_VAL
__NS21_MIN_286:
    CMP AX, 30000
    JLE __NS21_MAX_286
    JMP __NS21_ERROR_VAL
__NS21_MAX_286:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE#5 1174 
    MOV AX, 1174
    CMP AX, 1
    JGE __NS21_MIN_287
    JMP __NS21_ERROR_VAL
__NS21_MIN_287:
    CMP AX, 30000
    JLE __NS21_MAX_287
    JMP __NS21_ERROR_VAL
__NS21_MAX_287:
    MOV __NS21_MS, AX
    MOV CX, 622 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  1043 
    MOV AX, 1043
    CMP AX, 1
    JGE __NS21_MIN_288
    JMP __NS21_ERROR_VAL
__NS21_MIN_288:
    CMP AX, 30000
    JLE __NS21_MAX_288
    JMP __NS21_ERROR_VAL
__NS21_MAX_288:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_289
    JMP __NS21_ERROR_VAL
__NS21_MIN_289:
    CMP AX, 30000
    JLE __NS21_MAX_289
    JMP __NS21_ERROR_VAL
__NS21_MAX_289:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_290
    JMP __NS21_ERROR_VAL
__NS21_MIN_290:
    CMP AX, 30000
    JLE __NS21_MAX_290
    JMP __NS21_ERROR_VAL
__NS21_MAX_290:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_291
    JMP __NS21_ERROR_VAL
__NS21_MIN_291:
    CMP AX, 30000
    JLE __NS21_MAX_291
    JMP __NS21_ERROR_VAL
__NS21_MAX_291:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_292
    JMP __NS21_ERROR_VAL
__NS21_MIN_292:
    CMP AX, 30000
    JLE __NS21_MAX_292
    JMP __NS21_ERROR_VAL
__NS21_MAX_292:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_293
    JMP __NS21_ERROR_VAL
__NS21_MIN_293:
    CMP AX, 30000
    JLE __NS21_MAX_293
    JMP __NS21_ERROR_VAL
__NS21_MAX_293:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_294
    JMP __NS21_ERROR_VAL
__NS21_MIN_294:
    CMP AX, 30000
    JLE __NS21_MAX_294
    JMP __NS21_ERROR_VAL
__NS21_MAX_294:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_295
    JMP __NS21_ERROR_VAL
__NS21_MIN_295:
    CMP AX, 30000
    JLE __NS21_MAX_295
    JMP __NS21_ERROR_VAL
__NS21_MAX_295:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_296
    JMP __NS21_ERROR_VAL
__NS21_MIN_296:
    CMP AX, 30000
    JLE __NS21_MAX_296
    JMP __NS21_ERROR_VAL
__NS21_MAX_296:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 65 
    MOV AX, 65
    CMP AX, 1
    JGE __NS21_MIN_297
    JMP __NS21_ERROR_VAL
__NS21_MIN_297:
    CMP AX, 30000
    JLE __NS21_MAX_297
    JMP __NS21_ERROR_VAL
__NS21_MAX_297:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 65 
    MOV AX, 65
    CMP AX, 1
    JGE __NS21_MIN_298
    JMP __NS21_ERROR_VAL
__NS21_MIN_298:
    CMP AX, 30000
    JLE __NS21_MAX_298
    JMP __NS21_ERROR_VAL
__NS21_MAX_298:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 65 
    MOV AX, 65
    CMP AX, 1
    JGE __NS21_MIN_299
    JMP __NS21_ERROR_VAL
__NS21_MIN_299:
    CMP AX, 30000
    JLE __NS21_MAX_299
    JMP __NS21_ERROR_VAL
__NS21_MAX_299:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 66 
    MOV AX, 66
    CMP AX, 1
    JGE __NS21_MIN_300
    JMP __NS21_ERROR_VAL
__NS21_MIN_300:
    CMP AX, 30000
    JLE __NS21_MAX_300
    JMP __NS21_ERROR_VAL
__NS21_MAX_300:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_301
    JMP __NS21_ERROR_VAL
__NS21_MIN_301:
    CMP AX, 30000
    JLE __NS21_MAX_301
    JMP __NS21_ERROR_VAL
__NS21_MAX_301:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_302
    JMP __NS21_ERROR_VAL
__NS21_MIN_302:
    CMP AX, 30000
    JLE __NS21_MAX_302
    JMP __NS21_ERROR_VAL
__NS21_MAX_302:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR SOL5 1044 
    MOV AX, 1044
    CMP AX, 1
    JGE __NS21_MIN_303
    JMP __NS21_ERROR_VAL
__NS21_MIN_303:
    CMP AX, 30000
    JLE __NS21_MAX_303
    JMP __NS21_ERROR_VAL
__NS21_MAX_303:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_304
    JMP __NS21_ERROR_VAL
__NS21_MIN_304:
    CMP AX, 30000
    JLE __NS21_MAX_304
    JMP __NS21_ERROR_VAL
__NS21_MAX_304:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_305
    JMP __NS21_ERROR_VAL
__NS21_MIN_305:
    CMP AX, 30000
    JLE __NS21_MAX_305
    JMP __NS21_ERROR_VAL
__NS21_MAX_305:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_306
    JMP __NS21_ERROR_VAL
__NS21_MIN_306:
    CMP AX, 30000
    JLE __NS21_MAX_306
    JMP __NS21_ERROR_VAL
__NS21_MAX_306:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_307
    JMP __NS21_ERROR_VAL
__NS21_MIN_307:
    CMP AX, 30000
    JLE __NS21_MAX_307
    JMP __NS21_ERROR_VAL
__NS21_MAX_307:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_308
    JMP __NS21_ERROR_VAL
__NS21_MIN_308:
    CMP AX, 30000
    JLE __NS21_MAX_308
    JMP __NS21_ERROR_VAL
__NS21_MAX_308:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR LA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_309
    JMP __NS21_ERROR_VAL
__NS21_MIN_309:
    CMP AX, 30000
    JLE __NS21_MAX_309
    JMP __NS21_ERROR_VAL
__NS21_MAX_309:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_310
    JMP __NS21_ERROR_VAL
__NS21_MIN_310:
    CMP AX, 30000
    JLE __NS21_MAX_310
    JMP __NS21_ERROR_VAL
__NS21_MAX_310:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_311
    JMP __NS21_ERROR_VAL
__NS21_MIN_311:
    CMP AX, 30000
    JLE __NS21_MAX_311
    JMP __NS21_ERROR_VAL
__NS21_MAX_311:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_312
    JMP __NS21_ERROR_VAL
__NS21_MIN_312:
    CMP AX, 30000
    JLE __NS21_MAX_312
    JMP __NS21_ERROR_VAL
__NS21_MAX_312:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_313
    JMP __NS21_ERROR_VAL
__NS21_MIN_313:
    CMP AX, 30000
    JLE __NS21_MAX_313
    JMP __NS21_ERROR_VAL
__NS21_MAX_313:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_314
    JMP __NS21_ERROR_VAL
__NS21_MIN_314:
    CMP AX, 30000
    JLE __NS21_MAX_314
    JMP __NS21_ERROR_VAL
__NS21_MAX_314:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_315
    JMP __NS21_ERROR_VAL
__NS21_MIN_315:
    CMP AX, 30000
    JLE __NS21_MAX_315
    JMP __NS21_ERROR_VAL
__NS21_MAX_315:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_316
    JMP __NS21_ERROR_VAL
__NS21_MIN_316:
    CMP AX, 30000
    JLE __NS21_MAX_316
    JMP __NS21_ERROR_VAL
__NS21_MAX_316:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_317
    JMP __NS21_ERROR_VAL
__NS21_MIN_317:
    CMP AX, 30000
    JLE __NS21_MAX_317
    JMP __NS21_ERROR_VAL
__NS21_MAX_317:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO6 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_318
    JMP __NS21_ERROR_VAL
__NS21_MIN_318:
    CMP AX, 30000
    JLE __NS21_MAX_318
    JMP __NS21_ERROR_VAL
__NS21_MAX_318:
    MOV __NS21_MS, AX
    MOV CX, 1047 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#6 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_319
    JMP __NS21_ERROR_VAL
__NS21_MIN_319:
    CMP AX, 30000
    JLE __NS21_MAX_319
    JMP __NS21_ERROR_VAL
__NS21_MAX_319:
    MOV __NS21_MS, AX
    MOV CX, 1109 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_320
    JMP __NS21_ERROR_VAL
__NS21_MIN_320:
    CMP AX, 30000
    JLE __NS21_MAX_320
    JMP __NS21_ERROR_VAL
__NS21_MAX_320:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_321
    JMP __NS21_ERROR_VAL
__NS21_MIN_321:
    CMP AX, 30000
    JLE __NS21_MAX_321
    JMP __NS21_ERROR_VAL
__NS21_MAX_321:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_322
    JMP __NS21_ERROR_VAL
__NS21_MIN_322:
    CMP AX, 30000
    JLE __NS21_MAX_322
    JMP __NS21_ERROR_VAL
__NS21_MAX_322:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_323
    JMP __NS21_ERROR_VAL
__NS21_MIN_323:
    CMP AX, 30000
    JLE __NS21_MAX_323
    JMP __NS21_ERROR_VAL
__NS21_MAX_323:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 1174 
    MOV AX, 1174
    CMP AX, 1
    JGE __NS21_MIN_324
    JMP __NS21_ERROR_VAL
__NS21_MIN_324:
    CMP AX, 30000
    JLE __NS21_MAX_324
    JMP __NS21_ERROR_VAL
__NS21_MAX_324:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_325
    JMP __NS21_ERROR_VAL
__NS21_MIN_325:
    CMP AX, 30000
    JLE __NS21_MAX_325
    JMP __NS21_ERROR_VAL
__NS21_MAX_325:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_326
    JMP __NS21_ERROR_VAL
__NS21_MIN_326:
    CMP AX, 30000
    JLE __NS21_MAX_326
    JMP __NS21_ERROR_VAL
__NS21_MAX_326:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_327
    JMP __NS21_ERROR_VAL
__NS21_MIN_327:
    CMP AX, 30000
    JLE __NS21_MAX_327
    JMP __NS21_ERROR_VAL
__NS21_MAX_327:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_328
    JMP __NS21_ERROR_VAL
__NS21_MIN_328:
    CMP AX, 30000
    JLE __NS21_MAX_328
    JMP __NS21_ERROR_VAL
__NS21_MAX_328:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_329
    JMP __NS21_ERROR_VAL
__NS21_MIN_329:
    CMP AX, 30000
    JLE __NS21_MAX_329
    JMP __NS21_ERROR_VAL
__NS21_MAX_329:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_330
    JMP __NS21_ERROR_VAL
__NS21_MIN_330:
    CMP AX, 30000
    JLE __NS21_MAX_330
    JMP __NS21_ERROR_VAL
__NS21_MAX_330:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 521 
    MOV AX, 521
    CMP AX, 1
    JGE __NS21_MIN_331
    JMP __NS21_ERROR_VAL
__NS21_MIN_331:
    CMP AX, 30000
    JLE __NS21_MAX_331
    JMP __NS21_ERROR_VAL
__NS21_MAX_331:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_332
    JMP __NS21_ERROR_VAL
__NS21_MIN_332:
    CMP AX, 30000
    JLE __NS21_MAX_332
    JMP __NS21_ERROR_VAL
__NS21_MAX_332:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_333
    JMP __NS21_ERROR_VAL
__NS21_MIN_333:
    CMP AX, 30000
    JLE __NS21_MAX_333
    JMP __NS21_ERROR_VAL
__NS21_MAX_333:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 521 
    MOV AX, 521
    CMP AX, 1
    JGE __NS21_MIN_334
    JMP __NS21_ERROR_VAL
__NS21_MIN_334:
    CMP AX, 30000
    JLE __NS21_MAX_334
    JMP __NS21_ERROR_VAL
__NS21_MAX_334:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 1044 
    MOV AX, 1044
    CMP AX, 1
    JGE __NS21_MIN_335
    JMP __NS21_ERROR_VAL
__NS21_MIN_335:
    CMP AX, 30000
    JLE __NS21_MAX_335
    JMP __NS21_ERROR_VAL
__NS21_MAX_335:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_336
    JMP __NS21_ERROR_VAL
__NS21_MIN_336:
    CMP AX, 30000
    JLE __NS21_MAX_336
    JMP __NS21_ERROR_VAL
__NS21_MAX_336:
    MOV __NS21_MS, AX
    MOV CX, 880 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_337
    JMP __NS21_ERROR_VAL
__NS21_MIN_337:
    CMP AX, 30000
    JLE __NS21_MAX_337
    JMP __NS21_ERROR_VAL
__NS21_MAX_337:
    MOV __NS21_MS, AX
    MOV CX, 831 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_338
    JMP __NS21_ERROR_VAL
__NS21_MIN_338:
    CMP AX, 30000
    JLE __NS21_MAX_338
    JMP __NS21_ERROR_VAL
__NS21_MAX_338:
    MOV __NS21_MS, AX
    MOV CX, 784 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA#5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_339
    JMP __NS21_ERROR_VAL
__NS21_MIN_339:
    CMP AX, 30000
    JLE __NS21_MAX_339
    JMP __NS21_ERROR_VAL
__NS21_MAX_339:
    MOV __NS21_MS, AX
    MOV CX, 740 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_340
    JMP __NS21_ERROR_VAL
__NS21_MIN_340:
    CMP AX, 30000
    JLE __NS21_MAX_340
    JMP __NS21_ERROR_VAL
__NS21_MAX_340:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_341
    JMP __NS21_ERROR_VAL
__NS21_MIN_341:
    CMP AX, 30000
    JLE __NS21_MAX_341
    JMP __NS21_ERROR_VAL
__NS21_MAX_341:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_342
    JMP __NS21_ERROR_VAL
__NS21_MIN_342:
    CMP AX, 30000
    JLE __NS21_MAX_342
    JMP __NS21_ERROR_VAL
__NS21_MAX_342:
    MOV __NS21_MS, AX
    MOV CX, 622 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_343
    JMP __NS21_ERROR_VAL
__NS21_MIN_343:
    CMP AX, 30000
    JLE __NS21_MAX_343
    JMP __NS21_ERROR_VAL
__NS21_MAX_343:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 913 
    MOV AX, 913
    CMP AX, 1
    JGE __NS21_MIN_344
    JMP __NS21_ERROR_VAL
__NS21_MIN_344:
    CMP AX, 30000
    JLE __NS21_MAX_344
    JMP __NS21_ERROR_VAL
__NS21_MAX_344:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE#5 1174 
    MOV AX, 1174
    CMP AX, 1
    JGE __NS21_MIN_345
    JMP __NS21_ERROR_VAL
__NS21_MIN_345:
    CMP AX, 30000
    JLE __NS21_MAX_345
    JMP __NS21_ERROR_VAL
__NS21_MAX_345:
    MOV __NS21_MS, AX
    MOV CX, 622 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#3 1566 
    MOV AX, 1566
    CMP AX, 1
    JGE __NS21_MIN_346
    JMP __NS21_ERROR_VAL
__NS21_MIN_346:
    CMP AX, 30000
    JLE __NS21_MAX_346
    JMP __NS21_ERROR_VAL
__NS21_MAX_346:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 521 
    MOV AX, 521
    CMP AX, 1
    JGE __NS21_MIN_347
    JMP __NS21_ERROR_VAL
__NS21_MIN_347:
    CMP AX, 30000
    JLE __NS21_MAX_347
    JMP __NS21_ERROR_VAL
__NS21_MAX_347:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI4 1044 
    MOV AX, 1044
    CMP AX, 1
    JGE __NS21_MIN_348
    JMP __NS21_ERROR_VAL
__NS21_MIN_348:
    CMP AX, 30000
    JLE __NS21_MAX_348
    JMP __NS21_ERROR_VAL
__NS21_MAX_348:
    MOV __NS21_MS, AX
    MOV CX, 330 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 1043 
    MOV AX, 1043
    CMP AX, 1
    JGE __NS21_MIN_349
    JMP __NS21_ERROR_VAL
__NS21_MIN_349:
    CMP AX, 30000
    JLE __NS21_MAX_349
    JMP __NS21_ERROR_VAL
__NS21_MAX_349:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 2087 
    MOV AX, 2087
    CMP AX, 1
    JGE __NS21_MIN_350
    JMP __NS21_ERROR_VAL
__NS21_MIN_350:
    CMP AX, 30000
    JLE __NS21_MAX_350
    JMP __NS21_ERROR_VAL
__NS21_MAX_350:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  2087 
    MOV AX, 2087
    CMP AX, 1
    JGE __NS21_MIN_351
    JMP __NS21_ERROR_VAL
__NS21_MIN_351:
    CMP AX, 30000
    JLE __NS21_MAX_351
    JMP __NS21_ERROR_VAL
__NS21_MAX_351:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR LA#3 1565 
    MOV AX, 1565
    CMP AX, 1
    JGE __NS21_MIN_352
    JMP __NS21_ERROR_VAL
__NS21_MIN_352:
    CMP AX, 30000
    JLE __NS21_MAX_352
    JMP __NS21_ERROR_VAL
__NS21_MAX_352:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 522 
    MOV AX, 522
    CMP AX, 1
    JGE __NS21_MIN_353
    JMP __NS21_ERROR_VAL
__NS21_MIN_353:
    CMP AX, 30000
    JLE __NS21_MAX_353
    JMP __NS21_ERROR_VAL
__NS21_MAX_353:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI4 1044 
    MOV AX, 1044
    CMP AX, 1
    JGE __NS21_MIN_354
    JMP __NS21_ERROR_VAL
__NS21_MIN_354:
    CMP AX, 30000
    JLE __NS21_MAX_354
    JMP __NS21_ERROR_VAL
__NS21_MAX_354:
    MOV __NS21_MS, AX
    MOV CX, 330 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 1043 
    MOV AX, 1043
    CMP AX, 1
    JGE __NS21_MIN_355
    JMP __NS21_ERROR_VAL
__NS21_MIN_355:
    CMP AX, 30000
    JLE __NS21_MAX_355
    JMP __NS21_ERROR_VAL
__NS21_MAX_355:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 2087 
    MOV AX, 2087
    CMP AX, 1
    JGE __NS21_MIN_356
    JMP __NS21_ERROR_VAL
__NS21_MIN_356:
    CMP AX, 30000
    JLE __NS21_MAX_356
    JMP __NS21_ERROR_VAL
__NS21_MAX_356:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  2087 
    MOV AX, 2087
    CMP AX, 1
    JGE __NS21_MIN_357
    JMP __NS21_ERROR_VAL
__NS21_MIN_357:
    CMP AX, 30000
    JLE __NS21_MAX_357
    JMP __NS21_ERROR_VAL
__NS21_MAX_357:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_358
    JMP __NS21_ERROR_VAL
__NS21_MIN_358:
    CMP AX, 30000
    JLE __NS21_MAX_358
    JMP __NS21_ERROR_VAL
__NS21_MAX_358:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_359
    JMP __NS21_ERROR_VAL
__NS21_MIN_359:
    CMP AX, 30000
    JLE __NS21_MAX_359
    JMP __NS21_ERROR_VAL
__NS21_MAX_359:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_360
    JMP __NS21_ERROR_VAL
__NS21_MIN_360:
    CMP AX, 30000
    JLE __NS21_MAX_360
    JMP __NS21_ERROR_VAL
__NS21_MAX_360:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_361
    JMP __NS21_ERROR_VAL
__NS21_MIN_361:
    CMP AX, 30000
    JLE __NS21_MAX_361
    JMP __NS21_ERROR_VAL
__NS21_MAX_361:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_362
    JMP __NS21_ERROR_VAL
__NS21_MIN_362:
    CMP AX, 30000
    JLE __NS21_MAX_362
    JMP __NS21_ERROR_VAL
__NS21_MAX_362:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_363
    JMP __NS21_ERROR_VAL
__NS21_MIN_363:
    CMP AX, 30000
    JLE __NS21_MAX_363
    JMP __NS21_ERROR_VAL
__NS21_MAX_363:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_364
    JMP __NS21_ERROR_VAL
__NS21_MIN_364:
    CMP AX, 30000
    JLE __NS21_MAX_364
    JMP __NS21_ERROR_VAL
__NS21_MAX_364:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_365
    JMP __NS21_ERROR_VAL
__NS21_MIN_365:
    CMP AX, 30000
    JLE __NS21_MAX_365
    JMP __NS21_ERROR_VAL
__NS21_MAX_365:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_366
    JMP __NS21_ERROR_VAL
__NS21_MIN_366:
    CMP AX, 30000
    JLE __NS21_MAX_366
    JMP __NS21_ERROR_VAL
__NS21_MAX_366:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_367
    JMP __NS21_ERROR_VAL
__NS21_MIN_367:
    CMP AX, 30000
    JLE __NS21_MAX_367
    JMP __NS21_ERROR_VAL
__NS21_MAX_367:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_368
    JMP __NS21_ERROR_VAL
__NS21_MIN_368:
    CMP AX, 30000
    JLE __NS21_MAX_368
    JMP __NS21_ERROR_VAL
__NS21_MAX_368:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_369
    JMP __NS21_ERROR_VAL
__NS21_MIN_369:
    CMP AX, 30000
    JLE __NS21_MAX_369
    JMP __NS21_ERROR_VAL
__NS21_MAX_369:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_370
    JMP __NS21_ERROR_VAL
__NS21_MIN_370:
    CMP AX, 30000
    JLE __NS21_MAX_370
    JMP __NS21_ERROR_VAL
__NS21_MAX_370:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_371
    JMP __NS21_ERROR_VAL
__NS21_MIN_371:
    CMP AX, 30000
    JLE __NS21_MAX_371
    JMP __NS21_ERROR_VAL
__NS21_MAX_371:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_372
    JMP __NS21_ERROR_VAL
__NS21_MIN_372:
    CMP AX, 30000
    JLE __NS21_MAX_372
    JMP __NS21_ERROR_VAL
__NS21_MAX_372:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_373
    JMP __NS21_ERROR_VAL
__NS21_MIN_373:
    CMP AX, 30000
    JLE __NS21_MAX_373
    JMP __NS21_ERROR_VAL
__NS21_MAX_373:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_374
    JMP __NS21_ERROR_VAL
__NS21_MIN_374:
    CMP AX, 30000
    JLE __NS21_MAX_374
    JMP __NS21_ERROR_VAL
__NS21_MAX_374:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_375
    JMP __NS21_ERROR_VAL
__NS21_MIN_375:
    CMP AX, 30000
    JLE __NS21_MAX_375
    JMP __NS21_ERROR_VAL
__NS21_MAX_375:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_376
    JMP __NS21_ERROR_VAL
__NS21_MIN_376:
    CMP AX, 30000
    JLE __NS21_MAX_376
    JMP __NS21_ERROR_VAL
__NS21_MAX_376:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_377
    JMP __NS21_ERROR_VAL
__NS21_MIN_377:
    CMP AX, 30000
    JLE __NS21_MAX_377
    JMP __NS21_ERROR_VAL
__NS21_MAX_377:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_378
    JMP __NS21_ERROR_VAL
__NS21_MIN_378:
    CMP AX, 30000
    JLE __NS21_MAX_378
    JMP __NS21_ERROR_VAL
__NS21_MAX_378:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_379
    JMP __NS21_ERROR_VAL
__NS21_MIN_379:
    CMP AX, 30000
    JLE __NS21_MAX_379
    JMP __NS21_ERROR_VAL
__NS21_MAX_379:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_380
    JMP __NS21_ERROR_VAL
__NS21_MIN_380:
    CMP AX, 30000
    JLE __NS21_MAX_380
    JMP __NS21_ERROR_VAL
__NS21_MAX_380:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_381
    JMP __NS21_ERROR_VAL
__NS21_MIN_381:
    CMP AX, 30000
    JLE __NS21_MAX_381
    JMP __NS21_ERROR_VAL
__NS21_MAX_381:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_382
    JMP __NS21_ERROR_VAL
__NS21_MIN_382:
    CMP AX, 30000
    JLE __NS21_MAX_382
    JMP __NS21_ERROR_VAL
__NS21_MAX_382:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_383
    JMP __NS21_ERROR_VAL
__NS21_MIN_383:
    CMP AX, 30000
    JLE __NS21_MAX_383
    JMP __NS21_ERROR_VAL
__NS21_MAX_383:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_384
    JMP __NS21_ERROR_VAL
__NS21_MIN_384:
    CMP AX, 30000
    JLE __NS21_MAX_384
    JMP __NS21_ERROR_VAL
__NS21_MAX_384:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_385
    JMP __NS21_ERROR_VAL
__NS21_MIN_385:
    CMP AX, 30000
    JLE __NS21_MAX_385
    JMP __NS21_ERROR_VAL
__NS21_MAX_385:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_386
    JMP __NS21_ERROR_VAL
__NS21_MIN_386:
    CMP AX, 30000
    JLE __NS21_MAX_386
    JMP __NS21_ERROR_VAL
__NS21_MAX_386:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_387
    JMP __NS21_ERROR_VAL
__NS21_MIN_387:
    CMP AX, 30000
    JLE __NS21_MAX_387
    JMP __NS21_ERROR_VAL
__NS21_MAX_387:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_388
    JMP __NS21_ERROR_VAL
__NS21_MIN_388:
    CMP AX, 30000
    JLE __NS21_MAX_388
    JMP __NS21_ERROR_VAL
__NS21_MAX_388:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI3 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_389
    JMP __NS21_ERROR_VAL
__NS21_MIN_389:
    CMP AX, 30000
    JLE __NS21_MAX_389
    JMP __NS21_ERROR_VAL
__NS21_MAX_389:
    MOV __NS21_MS, AX
    MOV CX, 247 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_390
    JMP __NS21_ERROR_VAL
__NS21_MIN_390:
    CMP AX, 30000
    JLE __NS21_MAX_390
    JMP __NS21_ERROR_VAL
__NS21_MAX_390:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_391
    JMP __NS21_ERROR_VAL
__NS21_MIN_391:
    CMP AX, 30000
    JLE __NS21_MAX_391
    JMP __NS21_ERROR_VAL
__NS21_MAX_391:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_392
    JMP __NS21_ERROR_VAL
__NS21_MIN_392:
    CMP AX, 30000
    JLE __NS21_MAX_392
    JMP __NS21_ERROR_VAL
__NS21_MAX_392:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_393
    JMP __NS21_ERROR_VAL
__NS21_MIN_393:
    CMP AX, 30000
    JLE __NS21_MAX_393
    JMP __NS21_ERROR_VAL
__NS21_MAX_393:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_394
    JMP __NS21_ERROR_VAL
__NS21_MIN_394:
    CMP AX, 30000
    JLE __NS21_MAX_394
    JMP __NS21_ERROR_VAL
__NS21_MAX_394:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_395
    JMP __NS21_ERROR_VAL
__NS21_MIN_395:
    CMP AX, 30000
    JLE __NS21_MAX_395
    JMP __NS21_ERROR_VAL
__NS21_MAX_395:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_396
    JMP __NS21_ERROR_VAL
__NS21_MIN_396:
    CMP AX, 30000
    JLE __NS21_MAX_396
    JMP __NS21_ERROR_VAL
__NS21_MAX_396:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_397
    JMP __NS21_ERROR_VAL
__NS21_MIN_397:
    CMP AX, 30000
    JLE __NS21_MAX_397
    JMP __NS21_ERROR_VAL
__NS21_MAX_397:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_398
    JMP __NS21_ERROR_VAL
__NS21_MIN_398:
    CMP AX, 30000
    JLE __NS21_MAX_398
    JMP __NS21_ERROR_VAL
__NS21_MAX_398:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_399
    JMP __NS21_ERROR_VAL
__NS21_MIN_399:
    CMP AX, 30000
    JLE __NS21_MAX_399
    JMP __NS21_ERROR_VAL
__NS21_MAX_399:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_400
    JMP __NS21_ERROR_VAL
__NS21_MIN_400:
    CMP AX, 30000
    JLE __NS21_MAX_400
    JMP __NS21_ERROR_VAL
__NS21_MAX_400:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_401
    JMP __NS21_ERROR_VAL
__NS21_MIN_401:
    CMP AX, 30000
    JLE __NS21_MAX_401
    JMP __NS21_ERROR_VAL
__NS21_MAX_401:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_402
    JMP __NS21_ERROR_VAL
__NS21_MIN_402:
    CMP AX, 30000
    JLE __NS21_MAX_402
    JMP __NS21_ERROR_VAL
__NS21_MAX_402:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_403
    JMP __NS21_ERROR_VAL
__NS21_MIN_403:
    CMP AX, 30000
    JLE __NS21_MAX_403
    JMP __NS21_ERROR_VAL
__NS21_MAX_403:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_404
    JMP __NS21_ERROR_VAL
__NS21_MIN_404:
    CMP AX, 30000
    JLE __NS21_MAX_404
    JMP __NS21_ERROR_VAL
__NS21_MAX_404:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_405
    JMP __NS21_ERROR_VAL
__NS21_MIN_405:
    CMP AX, 30000
    JLE __NS21_MAX_405
    JMP __NS21_ERROR_VAL
__NS21_MAX_405:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_406
    JMP __NS21_ERROR_VAL
__NS21_MIN_406:
    CMP AX, 30000
    JLE __NS21_MAX_406
    JMP __NS21_ERROR_VAL
__NS21_MAX_406:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_407
    JMP __NS21_ERROR_VAL
__NS21_MIN_407:
    CMP AX, 30000
    JLE __NS21_MAX_407
    JMP __NS21_ERROR_VAL
__NS21_MAX_407:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_408
    JMP __NS21_ERROR_VAL
__NS21_MIN_408:
    CMP AX, 30000
    JLE __NS21_MAX_408
    JMP __NS21_ERROR_VAL
__NS21_MAX_408:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_409
    JMP __NS21_ERROR_VAL
__NS21_MIN_409:
    CMP AX, 30000
    JLE __NS21_MAX_409
    JMP __NS21_ERROR_VAL
__NS21_MAX_409:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_410
    JMP __NS21_ERROR_VAL
__NS21_MIN_410:
    CMP AX, 30000
    JLE __NS21_MAX_410
    JMP __NS21_ERROR_VAL
__NS21_MAX_410:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_411
    JMP __NS21_ERROR_VAL
__NS21_MIN_411:
    CMP AX, 30000
    JLE __NS21_MAX_411
    JMP __NS21_ERROR_VAL
__NS21_MAX_411:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_412
    JMP __NS21_ERROR_VAL
__NS21_MIN_412:
    CMP AX, 30000
    JLE __NS21_MAX_412
    JMP __NS21_ERROR_VAL
__NS21_MAX_412:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_413
    JMP __NS21_ERROR_VAL
__NS21_MIN_413:
    CMP AX, 30000
    JLE __NS21_MAX_413
    JMP __NS21_ERROR_VAL
__NS21_MAX_413:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_414
    JMP __NS21_ERROR_VAL
__NS21_MIN_414:
    CMP AX, 30000
    JLE __NS21_MAX_414
    JMP __NS21_ERROR_VAL
__NS21_MAX_414:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_415
    JMP __NS21_ERROR_VAL
__NS21_MIN_415:
    CMP AX, 30000
    JLE __NS21_MAX_415
    JMP __NS21_ERROR_VAL
__NS21_MAX_415:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_416
    JMP __NS21_ERROR_VAL
__NS21_MIN_416:
    CMP AX, 30000
    JLE __NS21_MAX_416
    JMP __NS21_ERROR_VAL
__NS21_MAX_416:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_417
    JMP __NS21_ERROR_VAL
__NS21_MIN_417:
    CMP AX, 30000
    JLE __NS21_MAX_417
    JMP __NS21_ERROR_VAL
__NS21_MAX_417:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_418
    JMP __NS21_ERROR_VAL
__NS21_MIN_418:
    CMP AX, 30000
    JLE __NS21_MAX_418
    JMP __NS21_ERROR_VAL
__NS21_MAX_418:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_419
    JMP __NS21_ERROR_VAL
__NS21_MIN_419:
    CMP AX, 30000
    JLE __NS21_MAX_419
    JMP __NS21_ERROR_VAL
__NS21_MAX_419:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_420
    JMP __NS21_ERROR_VAL
__NS21_MIN_420:
    CMP AX, 30000
    JLE __NS21_MAX_420
    JMP __NS21_ERROR_VAL
__NS21_MAX_420:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_421
    JMP __NS21_ERROR_VAL
__NS21_MIN_421:
    CMP AX, 30000
    JLE __NS21_MAX_421
    JMP __NS21_ERROR_VAL
__NS21_MAX_421:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_422
    JMP __NS21_ERROR_VAL
__NS21_MIN_422:
    CMP AX, 30000
    JLE __NS21_MAX_422
    JMP __NS21_ERROR_VAL
__NS21_MAX_422:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_423
    JMP __NS21_ERROR_VAL
__NS21_MIN_423:
    CMP AX, 30000
    JLE __NS21_MAX_423
    JMP __NS21_ERROR_VAL
__NS21_MAX_423:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_424
    JMP __NS21_ERROR_VAL
__NS21_MIN_424:
    CMP AX, 30000
    JLE __NS21_MAX_424
    JMP __NS21_ERROR_VAL
__NS21_MAX_424:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_425
    JMP __NS21_ERROR_VAL
__NS21_MIN_425:
    CMP AX, 30000
    JLE __NS21_MAX_425
    JMP __NS21_ERROR_VAL
__NS21_MAX_425:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_426
    JMP __NS21_ERROR_VAL
__NS21_MIN_426:
    CMP AX, 30000
    JLE __NS21_MAX_426
    JMP __NS21_ERROR_VAL
__NS21_MAX_426:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_427
    JMP __NS21_ERROR_VAL
__NS21_MIN_427:
    CMP AX, 30000
    JLE __NS21_MAX_427
    JMP __NS21_ERROR_VAL
__NS21_MAX_427:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_428
    JMP __NS21_ERROR_VAL
__NS21_MIN_428:
    CMP AX, 30000
    JLE __NS21_MAX_428
    JMP __NS21_ERROR_VAL
__NS21_MAX_428:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_429
    JMP __NS21_ERROR_VAL
__NS21_MIN_429:
    CMP AX, 30000
    JLE __NS21_MAX_429
    JMP __NS21_ERROR_VAL
__NS21_MAX_429:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR FA5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_430
    JMP __NS21_ERROR_VAL
__NS21_MIN_430:
    CMP AX, 30000
    JLE __NS21_MAX_430
    JMP __NS21_ERROR_VAL
__NS21_MAX_430:
    MOV __NS21_MS, AX
    MOV CX, 698 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_431
    JMP __NS21_ERROR_VAL
__NS21_MIN_431:
    CMP AX, 30000
    JLE __NS21_MAX_431
    JMP __NS21_ERROR_VAL
__NS21_MAX_431:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_432
    JMP __NS21_ERROR_VAL
__NS21_MIN_432:
    CMP AX, 30000
    JLE __NS21_MAX_432
    JMP __NS21_ERROR_VAL
__NS21_MAX_432:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_433
    JMP __NS21_ERROR_VAL
__NS21_MIN_433:
    CMP AX, 30000
    JLE __NS21_MAX_433
    JMP __NS21_ERROR_VAL
__NS21_MAX_433:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR MI5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_434
    JMP __NS21_ERROR_VAL
__NS21_MIN_434:
    CMP AX, 30000
    JLE __NS21_MAX_434
    JMP __NS21_ERROR_VAL
__NS21_MAX_434:
    MOV __NS21_MS, AX
    MOV CX, 659 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: SILENCIO  131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_435
    JMP __NS21_ERROR_VAL
__NS21_MIN_435:
    CMP AX, 30000
    JLE __NS21_MAX_435
    JMP __NS21_ERROR_VAL
__NS21_MAX_435:
    MOV __NS21_MS, AX
    CALL RUTINA_SILENCIO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_436
    JMP __NS21_ERROR_VAL
__NS21_MIN_436:
    CMP AX, 30000
    JLE __NS21_MAX_436
    JMP __NS21_ERROR_VAL
__NS21_MAX_436:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_437
    JMP __NS21_ERROR_VAL
__NS21_MIN_437:
    CMP AX, 30000
    JLE __NS21_MAX_437
    JMP __NS21_ERROR_VAL
__NS21_MAX_437:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_438
    JMP __NS21_ERROR_VAL
__NS21_MIN_438:
    CMP AX, 30000
    JLE __NS21_MAX_438
    JMP __NS21_ERROR_VAL
__NS21_MAX_438:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_439
    JMP __NS21_ERROR_VAL
__NS21_MIN_439:
    CMP AX, 30000
    JLE __NS21_MAX_439
    JMP __NS21_ERROR_VAL
__NS21_MAX_439:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_440
    JMP __NS21_ERROR_VAL
__NS21_MIN_440:
    CMP AX, 30000
    JLE __NS21_MAX_440
    JMP __NS21_ERROR_VAL
__NS21_MAX_440:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_441
    JMP __NS21_ERROR_VAL
__NS21_MIN_441:
    CMP AX, 30000
    JLE __NS21_MAX_441
    JMP __NS21_ERROR_VAL
__NS21_MAX_441:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_442
    JMP __NS21_ERROR_VAL
__NS21_MIN_442:
    CMP AX, 30000
    JLE __NS21_MAX_442
    JMP __NS21_ERROR_VAL
__NS21_MAX_442:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_443
    JMP __NS21_ERROR_VAL
__NS21_MIN_443:
    CMP AX, 30000
    JLE __NS21_MAX_443
    JMP __NS21_ERROR_VAL
__NS21_MAX_443:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_444
    JMP __NS21_ERROR_VAL
__NS21_MIN_444:
    CMP AX, 30000
    JLE __NS21_MAX_444
    JMP __NS21_ERROR_VAL
__NS21_MAX_444:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_445
    JMP __NS21_ERROR_VAL
__NS21_MIN_445:
    CMP AX, 30000
    JLE __NS21_MAX_445
    JMP __NS21_ERROR_VAL
__NS21_MAX_445:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_446
    JMP __NS21_ERROR_VAL
__NS21_MIN_446:
    CMP AX, 30000
    JLE __NS21_MAX_446
    JMP __NS21_ERROR_VAL
__NS21_MAX_446:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_447
    JMP __NS21_ERROR_VAL
__NS21_MIN_447:
    CMP AX, 30000
    JLE __NS21_MAX_447
    JMP __NS21_ERROR_VAL
__NS21_MAX_447:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_448
    JMP __NS21_ERROR_VAL
__NS21_MIN_448:
    CMP AX, 30000
    JLE __NS21_MAX_448
    JMP __NS21_ERROR_VAL
__NS21_MAX_448:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_449
    JMP __NS21_ERROR_VAL
__NS21_MIN_449:
    CMP AX, 30000
    JLE __NS21_MAX_449
    JMP __NS21_ERROR_VAL
__NS21_MAX_449:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_450
    JMP __NS21_ERROR_VAL
__NS21_MIN_450:
    CMP AX, 30000
    JLE __NS21_MAX_450
    JMP __NS21_ERROR_VAL
__NS21_MAX_450:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_451
    JMP __NS21_ERROR_VAL
__NS21_MIN_451:
    CMP AX, 30000
    JLE __NS21_MAX_451
    JMP __NS21_ERROR_VAL
__NS21_MAX_451:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_452
    JMP __NS21_ERROR_VAL
__NS21_MIN_452:
    CMP AX, 30000
    JLE __NS21_MAX_452
    JMP __NS21_ERROR_VAL
__NS21_MAX_452:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_453
    JMP __NS21_ERROR_VAL
__NS21_MIN_453:
    CMP AX, 30000
    JLE __NS21_MAX_453
    JMP __NS21_ERROR_VAL
__NS21_MAX_453:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_454
    JMP __NS21_ERROR_VAL
__NS21_MIN_454:
    CMP AX, 30000
    JLE __NS21_MAX_454
    JMP __NS21_ERROR_VAL
__NS21_MAX_454:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_455
    JMP __NS21_ERROR_VAL
__NS21_MIN_455:
    CMP AX, 30000
    JLE __NS21_MAX_455
    JMP __NS21_ERROR_VAL
__NS21_MAX_455:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_456
    JMP __NS21_ERROR_VAL
__NS21_MIN_456:
    CMP AX, 30000
    JLE __NS21_MAX_456
    JMP __NS21_ERROR_VAL
__NS21_MAX_456:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_457
    JMP __NS21_ERROR_VAL
__NS21_MIN_457:
    CMP AX, 30000
    JLE __NS21_MAX_457
    JMP __NS21_ERROR_VAL
__NS21_MAX_457:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_458
    JMP __NS21_ERROR_VAL
__NS21_MIN_458:
    CMP AX, 30000
    JLE __NS21_MAX_458
    JMP __NS21_ERROR_VAL
__NS21_MAX_458:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_459
    JMP __NS21_ERROR_VAL
__NS21_MIN_459:
    CMP AX, 30000
    JLE __NS21_MAX_459
    JMP __NS21_ERROR_VAL
__NS21_MAX_459:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_460
    JMP __NS21_ERROR_VAL
__NS21_MIN_460:
    CMP AX, 30000
    JLE __NS21_MAX_460
    JMP __NS21_ERROR_VAL
__NS21_MAX_460:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_461
    JMP __NS21_ERROR_VAL
__NS21_MIN_461:
    CMP AX, 30000
    JLE __NS21_MAX_461
    JMP __NS21_ERROR_VAL
__NS21_MAX_461:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_462
    JMP __NS21_ERROR_VAL
__NS21_MIN_462:
    CMP AX, 30000
    JLE __NS21_MAX_462
    JMP __NS21_ERROR_VAL
__NS21_MAX_462:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_463
    JMP __NS21_ERROR_VAL
__NS21_MIN_463:
    CMP AX, 30000
    JLE __NS21_MAX_463
    JMP __NS21_ERROR_VAL
__NS21_MAX_463:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_464
    JMP __NS21_ERROR_VAL
__NS21_MIN_464:
    CMP AX, 30000
    JLE __NS21_MAX_464
    JMP __NS21_ERROR_VAL
__NS21_MAX_464:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_465
    JMP __NS21_ERROR_VAL
__NS21_MIN_465:
    CMP AX, 30000
    JLE __NS21_MAX_465
    JMP __NS21_ERROR_VAL
__NS21_MAX_465:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_466
    JMP __NS21_ERROR_VAL
__NS21_MIN_466:
    CMP AX, 30000
    JLE __NS21_MAX_466
    JMP __NS21_ERROR_VAL
__NS21_MAX_466:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_467
    JMP __NS21_ERROR_VAL
__NS21_MIN_467:
    CMP AX, 30000
    JLE __NS21_MAX_467
    JMP __NS21_ERROR_VAL
__NS21_MAX_467:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_468
    JMP __NS21_ERROR_VAL
__NS21_MIN_468:
    CMP AX, 30000
    JLE __NS21_MAX_468
    JMP __NS21_ERROR_VAL
__NS21_MAX_468:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_469
    JMP __NS21_ERROR_VAL
__NS21_MIN_469:
    CMP AX, 30000
    JLE __NS21_MAX_469
    JMP __NS21_ERROR_VAL
__NS21_MAX_469:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_470
    JMP __NS21_ERROR_VAL
__NS21_MIN_470:
    CMP AX, 30000
    JLE __NS21_MAX_470
    JMP __NS21_ERROR_VAL
__NS21_MAX_470:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_471
    JMP __NS21_ERROR_VAL
__NS21_MIN_471:
    CMP AX, 30000
    JLE __NS21_MAX_471
    JMP __NS21_ERROR_VAL
__NS21_MAX_471:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_472
    JMP __NS21_ERROR_VAL
__NS21_MIN_472:
    CMP AX, 30000
    JLE __NS21_MAX_472
    JMP __NS21_ERROR_VAL
__NS21_MAX_472:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_473
    JMP __NS21_ERROR_VAL
__NS21_MIN_473:
    CMP AX, 30000
    JLE __NS21_MAX_473
    JMP __NS21_ERROR_VAL
__NS21_MAX_473:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_474
    JMP __NS21_ERROR_VAL
__NS21_MIN_474:
    CMP AX, 30000
    JLE __NS21_MAX_474
    JMP __NS21_ERROR_VAL
__NS21_MAX_474:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_475
    JMP __NS21_ERROR_VAL
__NS21_MIN_475:
    CMP AX, 30000
    JLE __NS21_MAX_475
    JMP __NS21_ERROR_VAL
__NS21_MAX_475:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_476
    JMP __NS21_ERROR_VAL
__NS21_MIN_476:
    CMP AX, 30000
    JLE __NS21_MAX_476
    JMP __NS21_ERROR_VAL
__NS21_MAX_476:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_477
    JMP __NS21_ERROR_VAL
__NS21_MIN_477:
    CMP AX, 30000
    JLE __NS21_MAX_477
    JMP __NS21_ERROR_VAL
__NS21_MAX_477:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_478
    JMP __NS21_ERROR_VAL
__NS21_MIN_478:
    CMP AX, 30000
    JLE __NS21_MAX_478
    JMP __NS21_ERROR_VAL
__NS21_MAX_478:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_479
    JMP __NS21_ERROR_VAL
__NS21_MIN_479:
    CMP AX, 30000
    JLE __NS21_MAX_479
    JMP __NS21_ERROR_VAL
__NS21_MAX_479:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_480
    JMP __NS21_ERROR_VAL
__NS21_MIN_480:
    CMP AX, 30000
    JLE __NS21_MAX_480
    JMP __NS21_ERROR_VAL
__NS21_MAX_480:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_481
    JMP __NS21_ERROR_VAL
__NS21_MIN_481:
    CMP AX, 30000
    JLE __NS21_MAX_481
    JMP __NS21_ERROR_VAL
__NS21_MAX_481:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_482
    JMP __NS21_ERROR_VAL
__NS21_MIN_482:
    CMP AX, 30000
    JLE __NS21_MAX_482
    JMP __NS21_ERROR_VAL
__NS21_MAX_482:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_483
    JMP __NS21_ERROR_VAL
__NS21_MIN_483:
    CMP AX, 30000
    JLE __NS21_MAX_483
    JMP __NS21_ERROR_VAL
__NS21_MAX_483:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_484
    JMP __NS21_ERROR_VAL
__NS21_MIN_484:
    CMP AX, 30000
    JLE __NS21_MAX_484
    JMP __NS21_ERROR_VAL
__NS21_MAX_484:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_485
    JMP __NS21_ERROR_VAL
__NS21_MIN_485:
    CMP AX, 30000
    JLE __NS21_MAX_485
    JMP __NS21_ERROR_VAL
__NS21_MAX_485:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_486
    JMP __NS21_ERROR_VAL
__NS21_MIN_486:
    CMP AX, 30000
    JLE __NS21_MAX_486
    JMP __NS21_ERROR_VAL
__NS21_MAX_486:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_487
    JMP __NS21_ERROR_VAL
__NS21_MIN_487:
    CMP AX, 30000
    JLE __NS21_MAX_487
    JMP __NS21_ERROR_VAL
__NS21_MAX_487:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_488
    JMP __NS21_ERROR_VAL
__NS21_MIN_488:
    CMP AX, 30000
    JLE __NS21_MAX_488
    JMP __NS21_ERROR_VAL
__NS21_MAX_488:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_489
    JMP __NS21_ERROR_VAL
__NS21_MIN_489:
    CMP AX, 30000
    JLE __NS21_MAX_489
    JMP __NS21_ERROR_VAL
__NS21_MAX_489:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_490
    JMP __NS21_ERROR_VAL
__NS21_MIN_490:
    CMP AX, 30000
    JLE __NS21_MAX_490
    JMP __NS21_ERROR_VAL
__NS21_MAX_490:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_491
    JMP __NS21_ERROR_VAL
__NS21_MIN_491:
    CMP AX, 30000
    JLE __NS21_MAX_491
    JMP __NS21_ERROR_VAL
__NS21_MAX_491:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_492
    JMP __NS21_ERROR_VAL
__NS21_MIN_492:
    CMP AX, 30000
    JLE __NS21_MAX_492
    JMP __NS21_ERROR_VAL
__NS21_MAX_492:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_493
    JMP __NS21_ERROR_VAL
__NS21_MIN_493:
    CMP AX, 30000
    JLE __NS21_MAX_493
    JMP __NS21_ERROR_VAL
__NS21_MAX_493:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_494
    JMP __NS21_ERROR_VAL
__NS21_MIN_494:
    CMP AX, 30000
    JLE __NS21_MAX_494
    JMP __NS21_ERROR_VAL
__NS21_MAX_494:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_495
    JMP __NS21_ERROR_VAL
__NS21_MIN_495:
    CMP AX, 30000
    JLE __NS21_MAX_495
    JMP __NS21_ERROR_VAL
__NS21_MAX_495:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_496
    JMP __NS21_ERROR_VAL
__NS21_MIN_496:
    CMP AX, 30000
    JLE __NS21_MAX_496
    JMP __NS21_ERROR_VAL
__NS21_MAX_496:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_497
    JMP __NS21_ERROR_VAL
__NS21_MIN_497:
    CMP AX, 30000
    JLE __NS21_MAX_497
    JMP __NS21_ERROR_VAL
__NS21_MAX_497:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_498
    JMP __NS21_ERROR_VAL
__NS21_MIN_498:
    CMP AX, 30000
    JLE __NS21_MAX_498
    JMP __NS21_ERROR_VAL
__NS21_MAX_498:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_499
    JMP __NS21_ERROR_VAL
__NS21_MIN_499:
    CMP AX, 30000
    JLE __NS21_MAX_499
    JMP __NS21_ERROR_VAL
__NS21_MAX_499:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_500
    JMP __NS21_ERROR_VAL
__NS21_MIN_500:
    CMP AX, 30000
    JLE __NS21_MAX_500
    JMP __NS21_ERROR_VAL
__NS21_MAX_500:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_501
    JMP __NS21_ERROR_VAL
__NS21_MIN_501:
    CMP AX, 30000
    JLE __NS21_MAX_501
    JMP __NS21_ERROR_VAL
__NS21_MAX_501:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_502
    JMP __NS21_ERROR_VAL
__NS21_MIN_502:
    CMP AX, 30000
    JLE __NS21_MAX_502
    JMP __NS21_ERROR_VAL
__NS21_MAX_502:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_503
    JMP __NS21_ERROR_VAL
__NS21_MIN_503:
    CMP AX, 30000
    JLE __NS21_MAX_503
    JMP __NS21_ERROR_VAL
__NS21_MAX_503:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_504
    JMP __NS21_ERROR_VAL
__NS21_MIN_504:
    CMP AX, 30000
    JLE __NS21_MAX_504
    JMP __NS21_ERROR_VAL
__NS21_MAX_504:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_505
    JMP __NS21_ERROR_VAL
__NS21_MIN_505:
    CMP AX, 30000
    JLE __NS21_MAX_505
    JMP __NS21_ERROR_VAL
__NS21_MAX_505:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_506
    JMP __NS21_ERROR_VAL
__NS21_MIN_506:
    CMP AX, 30000
    JLE __NS21_MAX_506
    JMP __NS21_ERROR_VAL
__NS21_MAX_506:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_507
    JMP __NS21_ERROR_VAL
__NS21_MIN_507:
    CMP AX, 30000
    JLE __NS21_MAX_507
    JMP __NS21_ERROR_VAL
__NS21_MAX_507:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_508
    JMP __NS21_ERROR_VAL
__NS21_MIN_508:
    CMP AX, 30000
    JLE __NS21_MAX_508
    JMP __NS21_ERROR_VAL
__NS21_MAX_508:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_509
    JMP __NS21_ERROR_VAL
__NS21_MIN_509:
    CMP AX, 30000
    JLE __NS21_MAX_509
    JMP __NS21_ERROR_VAL
__NS21_MAX_509:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_510
    JMP __NS21_ERROR_VAL
__NS21_MIN_510:
    CMP AX, 30000
    JLE __NS21_MAX_510
    JMP __NS21_ERROR_VAL
__NS21_MAX_510:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_511
    JMP __NS21_ERROR_VAL
__NS21_MIN_511:
    CMP AX, 30000
    JLE __NS21_MAX_511
    JMP __NS21_ERROR_VAL
__NS21_MAX_511:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_512
    JMP __NS21_ERROR_VAL
__NS21_MIN_512:
    CMP AX, 30000
    JLE __NS21_MAX_512
    JMP __NS21_ERROR_VAL
__NS21_MAX_512:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_513
    JMP __NS21_ERROR_VAL
__NS21_MIN_513:
    CMP AX, 30000
    JLE __NS21_MAX_513
    JMP __NS21_ERROR_VAL
__NS21_MAX_513:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_514
    JMP __NS21_ERROR_VAL
__NS21_MIN_514:
    CMP AX, 30000
    JLE __NS21_MAX_514
    JMP __NS21_ERROR_VAL
__NS21_MAX_514:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_515
    JMP __NS21_ERROR_VAL
__NS21_MIN_515:
    CMP AX, 30000
    JLE __NS21_MAX_515
    JMP __NS21_ERROR_VAL
__NS21_MAX_515:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_516
    JMP __NS21_ERROR_VAL
__NS21_MIN_516:
    CMP AX, 30000
    JLE __NS21_MAX_516
    JMP __NS21_ERROR_VAL
__NS21_MAX_516:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_517
    JMP __NS21_ERROR_VAL
__NS21_MIN_517:
    CMP AX, 30000
    JLE __NS21_MAX_517
    JMP __NS21_ERROR_VAL
__NS21_MAX_517:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_518
    JMP __NS21_ERROR_VAL
__NS21_MIN_518:
    CMP AX, 30000
    JLE __NS21_MAX_518
    JMP __NS21_ERROR_VAL
__NS21_MAX_518:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_519
    JMP __NS21_ERROR_VAL
__NS21_MIN_519:
    CMP AX, 30000
    JLE __NS21_MAX_519
    JMP __NS21_ERROR_VAL
__NS21_MAX_519:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_520
    JMP __NS21_ERROR_VAL
__NS21_MIN_520:
    CMP AX, 30000
    JLE __NS21_MAX_520
    JMP __NS21_ERROR_VAL
__NS21_MAX_520:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_521
    JMP __NS21_ERROR_VAL
__NS21_MIN_521:
    CMP AX, 30000
    JLE __NS21_MAX_521
    JMP __NS21_ERROR_VAL
__NS21_MAX_521:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_522
    JMP __NS21_ERROR_VAL
__NS21_MIN_522:
    CMP AX, 30000
    JLE __NS21_MAX_522
    JMP __NS21_ERROR_VAL
__NS21_MAX_522:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_523
    JMP __NS21_ERROR_VAL
__NS21_MIN_523:
    CMP AX, 30000
    JLE __NS21_MAX_523
    JMP __NS21_ERROR_VAL
__NS21_MAX_523:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_524
    JMP __NS21_ERROR_VAL
__NS21_MIN_524:
    CMP AX, 30000
    JLE __NS21_MAX_524
    JMP __NS21_ERROR_VAL
__NS21_MAX_524:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_525
    JMP __NS21_ERROR_VAL
__NS21_MIN_525:
    CMP AX, 30000
    JLE __NS21_MAX_525
    JMP __NS21_ERROR_VAL
__NS21_MAX_525:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_526
    JMP __NS21_ERROR_VAL
__NS21_MIN_526:
    CMP AX, 30000
    JLE __NS21_MAX_526
    JMP __NS21_ERROR_VAL
__NS21_MAX_526:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_527
    JMP __NS21_ERROR_VAL
__NS21_MIN_527:
    CMP AX, 30000
    JLE __NS21_MAX_527
    JMP __NS21_ERROR_VAL
__NS21_MAX_527:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_528
    JMP __NS21_ERROR_VAL
__NS21_MIN_528:
    CMP AX, 30000
    JLE __NS21_MAX_528
    JMP __NS21_ERROR_VAL
__NS21_MAX_528:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_529
    JMP __NS21_ERROR_VAL
__NS21_MIN_529:
    CMP AX, 30000
    JLE __NS21_MAX_529
    JMP __NS21_ERROR_VAL
__NS21_MAX_529:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_530
    JMP __NS21_ERROR_VAL
__NS21_MIN_530:
    CMP AX, 30000
    JLE __NS21_MAX_530
    JMP __NS21_ERROR_VAL
__NS21_MAX_530:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_531
    JMP __NS21_ERROR_VAL
__NS21_MIN_531:
    CMP AX, 30000
    JLE __NS21_MAX_531
    JMP __NS21_ERROR_VAL
__NS21_MAX_531:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_532
    JMP __NS21_ERROR_VAL
__NS21_MIN_532:
    CMP AX, 30000
    JLE __NS21_MAX_532
    JMP __NS21_ERROR_VAL
__NS21_MAX_532:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 260 
    MOV AX, 260
    CMP AX, 1
    JGE __NS21_MIN_533
    JMP __NS21_ERROR_VAL
__NS21_MIN_533:
    CMP AX, 30000
    JLE __NS21_MAX_533
    JMP __NS21_ERROR_VAL
__NS21_MAX_533:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_534
    JMP __NS21_ERROR_VAL
__NS21_MIN_534:
    CMP AX, 30000
    JLE __NS21_MAX_534
    JMP __NS21_ERROR_VAL
__NS21_MAX_534:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_535
    JMP __NS21_ERROR_VAL
__NS21_MIN_535:
    CMP AX, 30000
    JLE __NS21_MAX_535
    JMP __NS21_ERROR_VAL
__NS21_MAX_535:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_536
    JMP __NS21_ERROR_VAL
__NS21_MIN_536:
    CMP AX, 30000
    JLE __NS21_MAX_536
    JMP __NS21_ERROR_VAL
__NS21_MAX_536:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_537
    JMP __NS21_ERROR_VAL
__NS21_MIN_537:
    CMP AX, 30000
    JLE __NS21_MAX_537
    JMP __NS21_ERROR_VAL
__NS21_MAX_537:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO#5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_538
    JMP __NS21_ERROR_VAL
__NS21_MIN_538:
    CMP AX, 30000
    JLE __NS21_MAX_538
    JMP __NS21_ERROR_VAL
__NS21_MAX_538:
    MOV __NS21_MS, AX
    MOV CX, 554 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_539
    JMP __NS21_ERROR_VAL
__NS21_MIN_539:
    CMP AX, 30000
    JLE __NS21_MAX_539
    JMP __NS21_ERROR_VAL
__NS21_MAX_539:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_540
    JMP __NS21_ERROR_VAL
__NS21_MIN_540:
    CMP AX, 30000
    JLE __NS21_MAX_540
    JMP __NS21_ERROR_VAL
__NS21_MAX_540:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_541
    JMP __NS21_ERROR_VAL
__NS21_MIN_541:
    CMP AX, 30000
    JLE __NS21_MAX_541
    JMP __NS21_ERROR_VAL
__NS21_MAX_541:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_542
    JMP __NS21_ERROR_VAL
__NS21_MIN_542:
    CMP AX, 30000
    JLE __NS21_MAX_542
    JMP __NS21_ERROR_VAL
__NS21_MAX_542:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_543
    JMP __NS21_ERROR_VAL
__NS21_MIN_543:
    CMP AX, 30000
    JLE __NS21_MAX_543
    JMP __NS21_ERROR_VAL
__NS21_MAX_543:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_544
    JMP __NS21_ERROR_VAL
__NS21_MIN_544:
    CMP AX, 30000
    JLE __NS21_MAX_544
    JMP __NS21_ERROR_VAL
__NS21_MAX_544:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_545
    JMP __NS21_ERROR_VAL
__NS21_MIN_545:
    CMP AX, 30000
    JLE __NS21_MAX_545
    JMP __NS21_ERROR_VAL
__NS21_MAX_545:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_546
    JMP __NS21_ERROR_VAL
__NS21_MIN_546:
    CMP AX, 30000
    JLE __NS21_MAX_546
    JMP __NS21_ERROR_VAL
__NS21_MAX_546:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SI4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_547
    JMP __NS21_ERROR_VAL
__NS21_MIN_547:
    CMP AX, 30000
    JLE __NS21_MAX_547
    JMP __NS21_ERROR_VAL
__NS21_MAX_547:
    MOV __NS21_MS, AX
    MOV CX, 494 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_548
    JMP __NS21_ERROR_VAL
__NS21_MIN_548:
    CMP AX, 30000
    JLE __NS21_MAX_548
    JMP __NS21_ERROR_VAL
__NS21_MAX_548:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_549
    JMP __NS21_ERROR_VAL
__NS21_MIN_549:
    CMP AX, 30000
    JLE __NS21_MAX_549
    JMP __NS21_ERROR_VAL
__NS21_MAX_549:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_550
    JMP __NS21_ERROR_VAL
__NS21_MIN_550:
    CMP AX, 30000
    JLE __NS21_MAX_550
    JMP __NS21_ERROR_VAL
__NS21_MAX_550:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_551
    JMP __NS21_ERROR_VAL
__NS21_MIN_551:
    CMP AX, 30000
    JLE __NS21_MAX_551
    JMP __NS21_ERROR_VAL
__NS21_MAX_551:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_552
    JMP __NS21_ERROR_VAL
__NS21_MIN_552:
    CMP AX, 30000
    JLE __NS21_MAX_552
    JMP __NS21_ERROR_VAL
__NS21_MAX_552:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_553
    JMP __NS21_ERROR_VAL
__NS21_MIN_553:
    CMP AX, 30000
    JLE __NS21_MAX_553
    JMP __NS21_ERROR_VAL
__NS21_MAX_553:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_554
    JMP __NS21_ERROR_VAL
__NS21_MIN_554:
    CMP AX, 30000
    JLE __NS21_MAX_554
    JMP __NS21_ERROR_VAL
__NS21_MAX_554:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_555
    JMP __NS21_ERROR_VAL
__NS21_MIN_555:
    CMP AX, 30000
    JLE __NS21_MAX_555
    JMP __NS21_ERROR_VAL
__NS21_MAX_555:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_556
    JMP __NS21_ERROR_VAL
__NS21_MIN_556:
    CMP AX, 30000
    JLE __NS21_MAX_556
    JMP __NS21_ERROR_VAL
__NS21_MAX_556:
    MOV __NS21_MS, AX
    MOV CX, 466 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_557
    JMP __NS21_ERROR_VAL
__NS21_MIN_557:
    CMP AX, 30000
    JLE __NS21_MAX_557
    JMP __NS21_ERROR_VAL
__NS21_MAX_557:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_558
    JMP __NS21_ERROR_VAL
__NS21_MIN_558:
    CMP AX, 30000
    JLE __NS21_MAX_558
    JMP __NS21_ERROR_VAL
__NS21_MAX_558:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_559
    JMP __NS21_ERROR_VAL
__NS21_MIN_559:
    CMP AX, 30000
    JLE __NS21_MAX_559
    JMP __NS21_ERROR_VAL
__NS21_MAX_559:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_560
    JMP __NS21_ERROR_VAL
__NS21_MIN_560:
    CMP AX, 30000
    JLE __NS21_MAX_560
    JMP __NS21_ERROR_VAL
__NS21_MAX_560:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_561
    JMP __NS21_ERROR_VAL
__NS21_MIN_561:
    CMP AX, 30000
    JLE __NS21_MAX_561
    JMP __NS21_ERROR_VAL
__NS21_MAX_561:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_562
    JMP __NS21_ERROR_VAL
__NS21_MIN_562:
    CMP AX, 30000
    JLE __NS21_MAX_562
    JMP __NS21_ERROR_VAL
__NS21_MAX_562:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_563
    JMP __NS21_ERROR_VAL
__NS21_MIN_563:
    CMP AX, 30000
    JLE __NS21_MAX_563
    JMP __NS21_ERROR_VAL
__NS21_MAX_563:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_564
    JMP __NS21_ERROR_VAL
__NS21_MIN_564:
    CMP AX, 30000
    JLE __NS21_MAX_564
    JMP __NS21_ERROR_VAL
__NS21_MAX_564:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_565
    JMP __NS21_ERROR_VAL
__NS21_MIN_565:
    CMP AX, 30000
    JLE __NS21_MAX_565
    JMP __NS21_ERROR_VAL
__NS21_MAX_565:
    MOV __NS21_MS, AX
    MOV CX, 523 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_566
    JMP __NS21_ERROR_VAL
__NS21_MIN_566:
    CMP AX, 30000
    JLE __NS21_MAX_566
    JMP __NS21_ERROR_VAL
__NS21_MAX_566:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_567
    JMP __NS21_ERROR_VAL
__NS21_MIN_567:
    CMP AX, 30000
    JLE __NS21_MAX_567
    JMP __NS21_ERROR_VAL
__NS21_MAX_567:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_568
    JMP __NS21_ERROR_VAL
__NS21_MIN_568:
    CMP AX, 30000
    JLE __NS21_MAX_568
    JMP __NS21_ERROR_VAL
__NS21_MAX_568:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_569
    JMP __NS21_ERROR_VAL
__NS21_MIN_569:
    CMP AX, 30000
    JLE __NS21_MAX_569
    JMP __NS21_ERROR_VAL
__NS21_MAX_569:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_570
    JMP __NS21_ERROR_VAL
__NS21_MIN_570:
    CMP AX, 30000
    JLE __NS21_MAX_570
    JMP __NS21_ERROR_VAL
__NS21_MAX_570:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_571
    JMP __NS21_ERROR_VAL
__NS21_MIN_571:
    CMP AX, 30000
    JLE __NS21_MAX_571
    JMP __NS21_ERROR_VAL
__NS21_MAX_571:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_572
    JMP __NS21_ERROR_VAL
__NS21_MIN_572:
    CMP AX, 30000
    JLE __NS21_MAX_572
    JMP __NS21_ERROR_VAL
__NS21_MAX_572:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_573
    JMP __NS21_ERROR_VAL
__NS21_MIN_573:
    CMP AX, 30000
    JLE __NS21_MAX_573
    JMP __NS21_ERROR_VAL
__NS21_MAX_573:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_574
    JMP __NS21_ERROR_VAL
__NS21_MIN_574:
    CMP AX, 30000
    JLE __NS21_MAX_574
    JMP __NS21_ERROR_VAL
__NS21_MAX_574:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_575
    JMP __NS21_ERROR_VAL
__NS21_MIN_575:
    CMP AX, 30000
    JLE __NS21_MAX_575
    JMP __NS21_ERROR_VAL
__NS21_MAX_575:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_576
    JMP __NS21_ERROR_VAL
__NS21_MIN_576:
    CMP AX, 30000
    JLE __NS21_MAX_576
    JMP __NS21_ERROR_VAL
__NS21_MAX_576:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_577
    JMP __NS21_ERROR_VAL
__NS21_MIN_577:
    CMP AX, 30000
    JLE __NS21_MAX_577
    JMP __NS21_ERROR_VAL
__NS21_MAX_577:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_578
    JMP __NS21_ERROR_VAL
__NS21_MIN_578:
    CMP AX, 30000
    JLE __NS21_MAX_578
    JMP __NS21_ERROR_VAL
__NS21_MAX_578:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_579
    JMP __NS21_ERROR_VAL
__NS21_MIN_579:
    CMP AX, 30000
    JLE __NS21_MAX_579
    JMP __NS21_ERROR_VAL
__NS21_MAX_579:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_580
    JMP __NS21_ERROR_VAL
__NS21_MIN_580:
    CMP AX, 30000
    JLE __NS21_MAX_580
    JMP __NS21_ERROR_VAL
__NS21_MAX_580:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_581
    JMP __NS21_ERROR_VAL
__NS21_MIN_581:
    CMP AX, 30000
    JLE __NS21_MAX_581
    JMP __NS21_ERROR_VAL
__NS21_MAX_581:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_582
    JMP __NS21_ERROR_VAL
__NS21_MIN_582:
    CMP AX, 30000
    JLE __NS21_MAX_582
    JMP __NS21_ERROR_VAL
__NS21_MAX_582:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_583
    JMP __NS21_ERROR_VAL
__NS21_MIN_583:
    CMP AX, 30000
    JLE __NS21_MAX_583
    JMP __NS21_ERROR_VAL
__NS21_MAX_583:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_584
    JMP __NS21_ERROR_VAL
__NS21_MIN_584:
    CMP AX, 30000
    JLE __NS21_MAX_584
    JMP __NS21_ERROR_VAL
__NS21_MAX_584:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_585
    JMP __NS21_ERROR_VAL
__NS21_MIN_585:
    CMP AX, 30000
    JLE __NS21_MAX_585
    JMP __NS21_ERROR_VAL
__NS21_MAX_585:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#3 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_586
    JMP __NS21_ERROR_VAL
__NS21_MIN_586:
    CMP AX, 30000
    JLE __NS21_MAX_586
    JMP __NS21_ERROR_VAL
__NS21_MAX_586:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA#3 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_587
    JMP __NS21_ERROR_VAL
__NS21_MIN_587:
    CMP AX, 30000
    JLE __NS21_MAX_587
    JMP __NS21_ERROR_VAL
__NS21_MAX_587:
    MOV __NS21_MS, AX
    MOV CX, 233 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_588
    JMP __NS21_ERROR_VAL
__NS21_MIN_588:
    CMP AX, 30000
    JLE __NS21_MAX_588
    JMP __NS21_ERROR_VAL
__NS21_MAX_588:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_589
    JMP __NS21_ERROR_VAL
__NS21_MIN_589:
    CMP AX, 30000
    JLE __NS21_MAX_589
    JMP __NS21_ERROR_VAL
__NS21_MAX_589:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_590
    JMP __NS21_ERROR_VAL
__NS21_MIN_590:
    CMP AX, 30000
    JLE __NS21_MAX_590
    JMP __NS21_ERROR_VAL
__NS21_MAX_590:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_591
    JMP __NS21_ERROR_VAL
__NS21_MIN_591:
    CMP AX, 30000
    JLE __NS21_MAX_591
    JMP __NS21_ERROR_VAL
__NS21_MAX_591:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_592
    JMP __NS21_ERROR_VAL
__NS21_MIN_592:
    CMP AX, 30000
    JLE __NS21_MAX_592
    JMP __NS21_ERROR_VAL
__NS21_MAX_592:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_593
    JMP __NS21_ERROR_VAL
__NS21_MIN_593:
    CMP AX, 30000
    JLE __NS21_MAX_593
    JMP __NS21_ERROR_VAL
__NS21_MAX_593:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_594
    JMP __NS21_ERROR_VAL
__NS21_MIN_594:
    CMP AX, 30000
    JLE __NS21_MAX_594
    JMP __NS21_ERROR_VAL
__NS21_MAX_594:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_595
    JMP __NS21_ERROR_VAL
__NS21_MIN_595:
    CMP AX, 30000
    JLE __NS21_MAX_595
    JMP __NS21_ERROR_VAL
__NS21_MAX_595:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_596
    JMP __NS21_ERROR_VAL
__NS21_MIN_596:
    CMP AX, 30000
    JLE __NS21_MAX_596
    JMP __NS21_ERROR_VAL
__NS21_MAX_596:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR DO4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_597
    JMP __NS21_ERROR_VAL
__NS21_MIN_597:
    CMP AX, 30000
    JLE __NS21_MAX_597
    JMP __NS21_ERROR_VAL
__NS21_MAX_597:
    MOV __NS21_MS, AX
    MOV CX, 262 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_598
    JMP __NS21_ERROR_VAL
__NS21_MIN_598:
    CMP AX, 30000
    JLE __NS21_MAX_598
    JMP __NS21_ERROR_VAL
__NS21_MAX_598:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_599
    JMP __NS21_ERROR_VAL
__NS21_MIN_599:
    CMP AX, 30000
    JLE __NS21_MAX_599
    JMP __NS21_ERROR_VAL
__NS21_MAX_599:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_600
    JMP __NS21_ERROR_VAL
__NS21_MIN_600:
    CMP AX, 30000
    JLE __NS21_MAX_600
    JMP __NS21_ERROR_VAL
__NS21_MAX_600:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_601
    JMP __NS21_ERROR_VAL
__NS21_MIN_601:
    CMP AX, 30000
    JLE __NS21_MAX_601
    JMP __NS21_ERROR_VAL
__NS21_MAX_601:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_602
    JMP __NS21_ERROR_VAL
__NS21_MIN_602:
    CMP AX, 30000
    JLE __NS21_MAX_602
    JMP __NS21_ERROR_VAL
__NS21_MAX_602:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_603
    JMP __NS21_ERROR_VAL
__NS21_MIN_603:
    CMP AX, 30000
    JLE __NS21_MAX_603
    JMP __NS21_ERROR_VAL
__NS21_MAX_603:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_604
    JMP __NS21_ERROR_VAL
__NS21_MIN_604:
    CMP AX, 30000
    JLE __NS21_MAX_604
    JMP __NS21_ERROR_VAL
__NS21_MAX_604:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_605
    JMP __NS21_ERROR_VAL
__NS21_MIN_605:
    CMP AX, 30000
    JLE __NS21_MAX_605
    JMP __NS21_ERROR_VAL
__NS21_MAX_605:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_606
    JMP __NS21_ERROR_VAL
__NS21_MIN_606:
    CMP AX, 30000
    JLE __NS21_MAX_606
    JMP __NS21_ERROR_VAL
__NS21_MAX_606:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_607
    JMP __NS21_ERROR_VAL
__NS21_MIN_607:
    CMP AX, 30000
    JLE __NS21_MAX_607
    JMP __NS21_ERROR_VAL
__NS21_MAX_607:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_608
    JMP __NS21_ERROR_VAL
__NS21_MIN_608:
    CMP AX, 30000
    JLE __NS21_MAX_608
    JMP __NS21_ERROR_VAL
__NS21_MAX_608:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_609
    JMP __NS21_ERROR_VAL
__NS21_MIN_609:
    CMP AX, 30000
    JLE __NS21_MAX_609
    JMP __NS21_ERROR_VAL
__NS21_MAX_609:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_610
    JMP __NS21_ERROR_VAL
__NS21_MIN_610:
    CMP AX, 30000
    JLE __NS21_MAX_610
    JMP __NS21_ERROR_VAL
__NS21_MAX_610:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_611
    JMP __NS21_ERROR_VAL
__NS21_MIN_611:
    CMP AX, 30000
    JLE __NS21_MAX_611
    JMP __NS21_ERROR_VAL
__NS21_MAX_611:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_612
    JMP __NS21_ERROR_VAL
__NS21_MIN_612:
    CMP AX, 30000
    JLE __NS21_MAX_612
    JMP __NS21_ERROR_VAL
__NS21_MAX_612:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_613
    JMP __NS21_ERROR_VAL
__NS21_MIN_613:
    CMP AX, 30000
    JLE __NS21_MAX_613
    JMP __NS21_ERROR_VAL
__NS21_MAX_613:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_614
    JMP __NS21_ERROR_VAL
__NS21_MIN_614:
    CMP AX, 30000
    JLE __NS21_MAX_614
    JMP __NS21_ERROR_VAL
__NS21_MAX_614:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_615
    JMP __NS21_ERROR_VAL
__NS21_MIN_615:
    CMP AX, 30000
    JLE __NS21_MAX_615
    JMP __NS21_ERROR_VAL
__NS21_MAX_615:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_616
    JMP __NS21_ERROR_VAL
__NS21_MIN_616:
    CMP AX, 30000
    JLE __NS21_MAX_616
    JMP __NS21_ERROR_VAL
__NS21_MAX_616:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_617
    JMP __NS21_ERROR_VAL
__NS21_MIN_617:
    CMP AX, 30000
    JLE __NS21_MAX_617
    JMP __NS21_ERROR_VAL
__NS21_MAX_617:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE5 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_618
    JMP __NS21_ERROR_VAL
__NS21_MIN_618:
    CMP AX, 30000
    JLE __NS21_MAX_618
    JMP __NS21_ERROR_VAL
__NS21_MAX_618:
    MOV __NS21_MS, AX
    MOV CX, 587 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR LA4 391 
    MOV AX, 391
    CMP AX, 1
    JGE __NS21_MIN_619
    JMP __NS21_ERROR_VAL
__NS21_MIN_619:
    CMP AX, 30000
    JLE __NS21_MAX_619
    JMP __NS21_ERROR_VAL
__NS21_MAX_619:
    MOV __NS21_MS, AX
    MOV CX, 440 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL#4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_620
    JMP __NS21_ERROR_VAL
__NS21_MIN_620:
    CMP AX, 30000
    JLE __NS21_MAX_620
    JMP __NS21_ERROR_VAL
__NS21_MAX_620:
    MOV __NS21_MS, AX
    MOV CX, 415 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_621
    JMP __NS21_ERROR_VAL
__NS21_MIN_621:
    CMP AX, 30000
    JLE __NS21_MAX_621
    JMP __NS21_ERROR_VAL
__NS21_MAX_621:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 261 
    MOV AX, 261
    CMP AX, 1
    JGE __NS21_MIN_622
    JMP __NS21_ERROR_VAL
__NS21_MIN_622:
    CMP AX, 30000
    JLE __NS21_MAX_622
    JMP __NS21_ERROR_VAL
__NS21_MAX_622:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR RE4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_623
    JMP __NS21_ERROR_VAL
__NS21_MIN_623:
    CMP AX, 30000
    JLE __NS21_MAX_623
    JMP __NS21_ERROR_VAL
__NS21_MAX_623:
    MOV __NS21_MS, AX
    MOV CX, 294 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR FA4 131 
    MOV AX, 131
    CMP AX, 1
    JGE __NS21_MIN_624
    JMP __NS21_ERROR_VAL
__NS21_MIN_624:
    CMP AX, 30000
    JLE __NS21_MAX_624
    JMP __NS21_ERROR_VAL
__NS21_MAX_624:
    MOV __NS21_MS, AX
    MOV CX, 349 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

    ; Instrucción: TOCAR SOL4 130 
    MOV AX, 130
    CMP AX, 1
    JGE __NS21_MIN_625
    JMP __NS21_ERROR_VAL
__NS21_MIN_625:
    CMP AX, 30000
    JLE __NS21_MAX_625
    JMP __NS21_ERROR_VAL
__NS21_MAX_625:
    MOV __NS21_MS, AX
    MOV CX, 392 ; Frecuencia de la nota
    CALL RUTINA_SONIDO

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

; RETARDO: milisegundos -> CX:DX de microsegundos, sin truncar a 16 bits
RETARDO PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV AX, __NS21_MS
    MOV BX, 1000
    MUL BX
    MOV CX, DX
    MOV DX, AX
    MOV AH, 86h
    INT 15h
    JNC __NS21_WAIT_OK
    JMP __NS21_ERROR_BIOS
__NS21_WAIT_OK:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
RETARDO ENDP

__NS21_ERROR_VAL:
    LEA DX, __NS21_MSG_VAL
    JMP __NS21_ERROR_FIN
__NS21_ERROR_BIOS:
    LEA DX, __NS21_MSG_BIOS
__NS21_ERROR_FIN:
    IN AL, 61h
    AND AL, 0FCh        ; apagar siempre el PC Speaker antes de salir
    OUT 61h, AL
    MOV AH, 09h
    INT 21h
    MOV AX, 4C01h
    INT 21h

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
