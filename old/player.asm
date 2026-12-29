; PLAYER.ASM - Movimento e collisioni
; I muri alle estremita impediscono di uscire dalla riga.

try_move_right:
    ldx player_x          ; Posizione attuale
    inx                   ; Prova la casella a destra
    lda world_line_2,x    ; Legge la destinazione
    cmp #TILE_EMPTY
    bne try_move_right_end
    stx player_x          ; Conferma solo se libera

try_move_right_end:
    rts

try_move_left:
    ldx player_x          ; Posizione attuale
    dex                   ; Prova la casella a sinistra
    lda world_line_2,x    ; Legge la destinazione
    cmp #TILE_EMPTY
    bne try_move_left_end
    stx player_x          ; Conferma solo se libera

try_move_left_end:
    rts
