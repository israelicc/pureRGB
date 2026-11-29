	db DEX_KOFFING ; pokedex id

	db  40,  65,  95,  35,  60
	;   hp  atk  def  spd  spc

	db POISON, FIRE ; type ; PureRGBnote: CHANGED: typing changed to Poison/Fire; original Poison/Poison restorable via Type Guy
	db 190 ; catch rate
	db 114 ; base exp

	INCBIN "gfx/pokemon/front/koffing.pic", 0, 1 ; sprite dimensions
	dw KoffingPicFront, KoffingPicBackSW

	db SMOG, LEER, NO_MOVE, NO_MOVE ; level 1 learnset ; PureRGBnote: CHANGED: starter pattern damage + weak status
	db GROWTH_MEDIUM_SLOW ; growth rate ; PureRGBnote: CHANGED: aligned with starter growth rate

	; tm/hm learnset
	tmhm \
	PIN_MISSILE,\
	TOXIC,\
	BODY_SLAM,\
	DOUBLE_EDGE,\
	AMNESIA,\
	BARRIER,\
	THUNDERBOLT,\
	THUNDER,\
	KINESIS,\ ; FIREWALL
	REFLECT,\
	BIDE,\
	BARRAGE,\
	FIRE_BLAST,\
	FLAMETHROWER,\
	SLAM,\ ; FILTHY SLAM
	LIGHT_SCREEN,\
	SLUDGE,\
	SUBSTITUTE,\
	FLASH
	; end


	db BANK(KoffingPicFront)
	db BANK(KoffingPicFrontAlt)
	db BANK(KoffingPicBack)
	db BANK(KoffingPicBackSW)

	dw KoffingPicFrontAlt, KoffingPicBack

