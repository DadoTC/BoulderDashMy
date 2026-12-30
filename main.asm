;; MAIN.ASM - Programma principale
	!zone main
		
	!source "constants.asm"

* = $0801
	!basic 

start:
		jsr  init_screen

redraw:
		jsr  draw_world
		jsr  draw_player

.main_loop
		jsr  read_keyboard
		cmp  #MOVED
		beq  redraw
		cmp  #KEY_Q
		bne  .main_loop

		jsr  init_screen
		rts                  ; Ritorna al BASIC

	!source "keyboard.asm"
	!source "player.asm"
	!source "screen.asm"
	!source "world.asm"
	!source "variables.asm"
