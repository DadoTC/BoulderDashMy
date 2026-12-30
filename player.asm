;; PLAYER.ASM - I muri alle estremita delimitano la riga.
;; Il BEQ da read_keyboard non aggiunge indirizzi sullo stack.
;; RTS torna quindi direttamente al ciclo principale.
	!zone player


try_move_left:
		ldx  player_x
		dex
		jmp  check_move
		
try_move_right:
		ldx  player_x
		inx

		; X contiene la posizione candidata per entrambe le direzioni
check_move:
		lda  world_line_2, x
		cmp  #TILE_EMPTY
		bne  move_blocked
		stx  player_x
		lda  #MOVED
		rts

move_blocked:
		lda  #NO_MOVE
		rts
