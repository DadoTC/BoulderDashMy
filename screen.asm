;; SCREEN.ASM - Gestione dello schermo
	!zone screen

init_screen:
		lda  #COLOR_BLACK
		sta  BORDER_COLOR
	
		lda  #CLEAR_SCREEN
		jsr  CHROUT          ; Cancella lo schermo tramite KERNAL
		rts

draw_world:
		ldx  #$00            ; Prima colonna

draw_world_loop:
		; Prima riga
		lda  world_line_1, x
		jsr  draw_tile
		sta  SCREEN_RAM, x
		tya
		sta  COLOR_RAM, x
		
		; Seconda riga
		lda  world_line_2, x
		jsr  draw_tile
		sta  SCREEN_RAM + SCREEN_WIDTH, x
		tya
		sta  COLOR_RAM + SCREEN_WIDTH, x

		inx                  ; Passa alla colonna successiva
		cpx  #SCREEN_WIDTH
		bne  draw_world_loop
		rts

		; Ingresso: A = valore logico della casella
		; Uscita: A = codice video, X invariato
draw_tile:
		cmp  #TILE_WALL
		beq  draw_tile_wall
		lda  #COLOR_LIGHT_BLUE
		lda  #CHAR_EMPTY
		rts

draw_tile_wall:
		ldy  #COLOR_YELLOW
		lda  #CHAR_WALL
		rts

		; Sovrappone la P alla seconda riga
draw_player:
		ldy  #COLOR_LIGHT_BLUE
		ldx  player_x
		lda  #CHAR_PLAYER
		sta  SCREEN_RAM + SCREEN_WIDTH, x
		tya
		sta  COLOR_RAM + SCREEN_WIDTH, x
		rts
