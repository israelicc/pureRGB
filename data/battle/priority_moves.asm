; PureRGBnote: CHANGED: Priority moves are now stored in a list instead of hardcoded Quick Attack only.
; PureRGBnote: ADDED: status moves were added to this shared priority list (speed breaks ties).

PriorityMoves:
	db QUICK_ATTACK
; PureRGBnote: CHANGED: EXTREMESPEED (POUND id) joins the priority tier.
	db POUND ; EXTREMESPEED
	db COMET_PUNCH
	db WING_ATTACK
	db FLASH
	db SWIFT
	db TRANSFORM
	db MIRROR_MOVE
	db SONICBOOM
; PureRGBnote: ADDED: status moves join the same priority tier; faster move still wins ties.
	db STUN_SPORE
	db THUNDER_WAVE
	db GLARE
	db POISONPOWDER
; PureRGBnote: CHANGED: TOXIC no longer has priority; resolves by normal speed order.
; PureRGBnote: ADDED: FIREWALL joins the status-move priority tier.
	db KINESIS ; FIREWALL
; PureRGBnote: ADDED: stat-drop moves join the same priority list; faster move still wins ties.
	db TAIL_WHIP
	db LEER
	db GROWL
	db STRING_SHOT
	db SELFDESTRUCT
	db EXPLOSION
	db HAZE
	db MIST
	db -1 ; end

FarCheckPriority:
	ld c, d
; returns with c set if move in c is a priority move
CheckPriority:
	push hl
	ld hl, PriorityMoves         ; table of high priority moves
.priorityLoop
	ld a, [hli]                  ; read move from move table
	cp -1                        ; did we reach the end of the list
	jr z, .noPriority            ; if so, not a priority move
	cp c                         ; does it match the move about to be used?
	jr nz, .priorityLoop         ; continue as a normal move if not
	; if so, the move about to be used is a priority move
.foundPriority 
	scf
.noPriority
	pop hl
	ret
