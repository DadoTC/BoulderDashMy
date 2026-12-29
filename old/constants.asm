; CONSTANTS.ASM - Costanti del programma

; Memoria video
SCREEN_RAM = $0400

; Routine KERNAL
GETIN  = $ffe4
CHROUT = $ffd2

; Codici PETSCII
KEY_A        = $41
KEY_D        = $44
CLEAR_SCREEN = $93

SCREEN_WIDTH = 40

; Valori logici della mappa
TILE_EMPTY = 0
TILE_WALL  = 1

; Codici caratteri nella memoria video
CHAR_EMPTY  = $20
CHAR_WALL   = $a0
CHAR_PLAYER = $10
