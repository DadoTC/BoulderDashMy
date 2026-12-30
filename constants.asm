;; CONSTANTS.ASM - Costanti del programma
	!zone constant

;; Memoria video
SCREEN_RAM = $0400

;; Routine KERNAL
GETIN  = $ffe4
CHROUT = $ffd2

;; Codici PETSCII
KEY_A        = $41
KEY_D        = $44
KEY_Q        = $51
CLEAR_SCREEN = $93

SCREEN_WIDTH = 40

;; Valori logici della mappa
TILE_EMPTY = 0
TILE_WALL  = 1

;; Codici caratteri nella memoria video
CHAR_EMPTY  = $20
CHAR_WALL   = $a0
CHAR_PLAYER = $10

;; Risultati restituiti in A
NO_MOVE = 0
MOVED   = 1

;; colore bordo
BORDER_COLOR = $d020
COLOR_BLACK  = $00

;; colore muri
COLOR_RAM        = $d800
COLOR_LINE_2     = $d828

COLOR_YELLOW     = $07
COLOR_LIGHT_BLUE = $0e