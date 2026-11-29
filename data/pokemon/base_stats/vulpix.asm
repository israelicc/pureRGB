	db DEX_VULPIX ; pokedex id

	db  38,  41,  40,  65,  65
	;   hp  atk  def  spd  spc

	db FIRE, PSYCHIC_TYPE ; type ; PureRGBnote: CHANGED: typing changed to Fire/Psychic; original Fire/Fire restorable via Type Guy
	db 190 ; catch rate
	db 63 ; base exp

	INCBIN "gfx/pokemon/front/vulpix.pic", 0, 1 ; sprite dimensions
	dw VulpixPicFront, VulpixPicBackSW

	db EMBER, LEER, NO_MOVE, NO_MOVE ; level 1 learnset ; PureRGBnote: CHANGED: level-1 Tail Whip -> Leer
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm \
	TOXIC,\
	BODY_SLAM,\
	SLASH,\
	DOUBLE_EDGE,\
	AURORA_BEAM,\
	AMNESIA,\
	ROLLING_KICK,\
	BARRIER,\
	SOLARBEAM,\
	DIG,\
	KINESIS,\ ; FIREWALL
	REFLECT,\
	BIDE,\
	AGILITY,\
	BARRAGE,\
	FIRE_BLAST,\
	FLAMETHROWER,\
	LIGHT_SCREEN,\
	GLARE,\
	SUBSTITUTE,\
	CUT,\
	FLASH
	; end


	db BANK(VulpixPicFront)
	db 0
	db BANK(VulpixPicBack)
	db BANK(VulpixPicBackSW)

	dw 0, VulpixPicBack

