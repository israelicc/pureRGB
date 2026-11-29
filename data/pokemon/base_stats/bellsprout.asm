	db DEX_BELLSPROUT ; pokedex id

	db  50,  75,  35,  40,  70
	;   hp  atk  def  spd  spc

	db GRASS, DRAGON ; type ; PureRGBnote: CHANGED: typing changed to Grass/Dragon; original Grass/Poison restorable via Type Guy
	db 255 ; catch rate
	db 84 ; base exp

	INCBIN "gfx/pokemon/front/bellsprout.pic", 0, 1 ; sprite dimensions
	dw BellsproutPicFront, BellsproutPicBackSW

	db ROAR, LIGHT_SCREEN, NO_MOVE, NO_MOVE ; level 1 learnset ; PureRGBnote: CHANGED: starter pattern; Roar avoids 4x Grass vs Water/Ground
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm \
	LEECH_SEED,\
	PIN_MISSILE,\
	TOXIC,\
	SLASH,\
	DOUBLE_EDGE,\
	AMNESIA,\
	BARRIER,\
	RAZOR_LEAF,\
	SOLARBEAM,\
	MEGA_DRAIN,\
	SWORDS_DANCE,\
	REFLECT,\
	BIDE,\
	BARRAGE,\
	SLAM,\ ; FILTHY SLAM
	LIGHT_SCREEN,\
	SLUDGE,\
	GLARE,\
	SUBSTITUTE,\
	CUT,\
	FLASH
	; end


	db BANK(BellsproutPicFront)
	db 0
	db BANK(BellsproutPicBack)
	db BANK(BellsproutPicBackSW)

	dw 0, BellsproutPicBack

