		; MAIN.ASM - Programma principale
	!source "constants.asm"

* = $0801
	!basic 

start:
		jsr  init_screen

main_loop:
		jsr  read_keyboard
		jsr  draw_world
		jsr  draw_player
		jmp  main_loop

		; Inclusione dei moduli
	!source "keyboard.asm"
	!source "player.asm"
	!source "screen.asm"
	!source "world.asm"
	!source "variables.asm"
