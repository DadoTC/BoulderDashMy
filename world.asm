;; WORLD.ASM - Definizione del mondo di gioco
;; 0 = spazio libero, 1 = muro
;; Ogni riga contiene 40 caselle
	!zone world

world_line_1:
	!byte  1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	!byte  1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	!byte  1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	!byte  1, 1, 1, 1, 1, 1, 1, 1, 1, 1

;; Muri alle posizioni 0, 20 e 39
world_line_2:
	!byte  1, 0, 0, 0, 0, 0, 0, 0, 0, 0
	!byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	!byte  1, 0, 0, 0, 0, 0, 0, 0, 0, 0
	!byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 1
