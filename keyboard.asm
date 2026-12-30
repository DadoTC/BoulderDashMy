;; KEYBOARD.ASM - Restituisce in A NO_MOVE, MOVED oppure KEY_Q
	!zone keyboard

read_keyboard:
		jsr  GETIN
		cmp  #KEY_Q
		beq  keyboard_end
		cmp  #KEY_A
		beq  try_move_left
		cmp  #KEY_D
		beq  try_move_right

		lda  #NO_MOVE        ; Nessun tasto o tasto ignorato
keyboard_end:
		rts
