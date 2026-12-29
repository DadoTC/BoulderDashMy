; KEYBOARD.ASM - Gestione della tastiera

read_keyboard:
    jsr GETIN             ; Legge un carattere dal buffer
    cmp #$00
    beq read_keyboard_end ; Nessun carattere disponibile

    cmp #KEY_A
    beq keyboard_left
    cmp #KEY_D
    beq keyboard_right

; Ignora gli altri tasti
read_keyboard_end:
    rts

keyboard_left:
    jsr try_move_left
    rts

keyboard_right:
    jsr try_move_right
    rts
