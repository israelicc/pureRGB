; PureRGBnote: CHANGED: Many move effects or values were tweaked/changed
; PureRGBnote: CHANGED: Damaging move powers scaled ~20% lower (floor 15) since MAX_LEVEL = 50, to lengthen battles. Selfdestruct and Explosion keep original power.
; PureRGBnote: CHANGED: non-signature moves with accuracy <= 90 now lose 5 accuracy.
; PureRGBnote: CHANGED: moves at 95/100 accuracy now have 90; OHKO moves and Swift stay 100.

MACRO move
	db \1 ; animation (interchangeable with move id)
	db \2 ; effect
	db \3 ; power
	db \4 ; type
	db \5 percent ; accuracy
	db \6 ; pp
	ASSERT \6 <= 40, "PP must be 40 or less"
ENDM

Moves:
; Characteristics of each move.
	table_width MOVE_LENGTH
	move POUND,        NO_ADDITIONAL_EFFECT,        72, NORMAL,       90, 10 ; PureRGBnote: CHANGED: POUND renamed to EXTREMESPEED, priority move, signature for ARCANINE
	move KARATE_CHOP,  NO_ADDITIONAL_EFFECT,        40, FIGHTING,     90, 25 ; high crit ratio
	move DOUBLESLAP,   TWO_TO_FIVE_ATTACKS_EFFECT,  15, NORMAL,        80, 10
	move COMET_PUNCH,  NO_ADDITIONAL_EFFECT,        48, FIGHTING,     90, 15 ; priority move
	move MEGA_PUNCH,   MEGA_PUNCH_EFFECT,          80,  FIGHTING,     90, 20
	move PAY_DAY,      PAY_DAY_EFFECT,              48, NORMAL,       90, 20
	move FIRE_PUNCH,   BURN_SIDE_EFFECT1,           60, FIRE,         90, 15
	move ICE_PUNCH,    FREEZE_SIDE_EFFECT1,         60, ICE,          90, 15
	move THUNDERPUNCH, PARALYZE_SIDE_EFFECT1,       60, ELECTRIC,     90, 15
	move SCRATCH,      NO_ADDITIONAL_EFFECT,        32, NORMAL,       90, 35
	move VICEGRIP,     PARALYZE_SIDE_EFFECT2,       60, BUG,          90, 30
	move GUILLOTINE,   OHKO_EFFECT,                  1, BUG,          100,  1
	move RAZOR_WIND,   HEAL_EFFECT,                  0, FLYING,       90, 10 ; -> ROOST
	move SWORDS_DANCE, ATTACK_UP2_EFFECT,            0, FIRE,         90, 30
	move CUT,          NO_ADDITIONAL_EFFECT,        56, BUG,          90, 30
	move GUST,         NO_ADDITIONAL_EFFECT,        32, FLYING,       90, 35
	move WING_ATTACK,  NO_ADDITIONAL_EFFECT,        40, FLYING,       90, 35 ; priority move
	move WHIRLWIND,    CONFUSION_BIG_SIDE_EFFECT,  88,  FLYING,        80, 10
	move FLY,          FLY_EFFECT,                  72, FLYING,       90, 15
	move BIND,         TRAPPING_EFFECT,             20, ROCK,          80, 15
	move SLAM,         NO_ADDITIONAL_EFFECT,        64, POISON,       90, 20 ; -> FILTHY SLAM
	move VINE_WHIP,    NO_ADDITIONAL_EFFECT,        32, GRASS,        90, 15
	move STOMP,        FLINCH_SIDE_EFFECT2,         52, NORMAL,       90, 20
	move DOUBLE_KICK,  ATTACK_TWICE_EFFECT,         24, FIGHTING,     90, 30
	move MEGA_KICK,    NO_ADDITIONAL_EFFECT,       96,  FIGHTING,      90,  5
	move JUMP_KICK,    JUMP_KICK_EFFECT,            56, FIGHTING,      90, 25
	move ROLLING_KICK, FLINCH_SIDE_EFFECT2,         48, ROCK,         90, 15
	move SAND_ATTACK,  ACCURACY_DOWN1_EFFECT,        0, GROUND,       90, 15
	move HEADBUTT,     FLINCH_SIDE_EFFECT2,         60, NORMAL,       90, 15
	move HORN_ATTACK,  NO_ADDITIONAL_EFFECT,        52, ROCK,         90, 25
	move FURY_ATTACK,  ATTACK_TWICE_EFFECT,         32, FLYING,       90, 20
	move HORN_DRILL,   OHKO_EFFECT,                  1, NORMAL,       100,  1
	move TACKLE,       NO_ADDITIONAL_EFFECT,        28, NORMAL,       90, 35
	move BODY_SLAM,    PARALYZE_SIDE_EFFECT2,       68, NORMAL,       90, 15
	move WRAP,         TRAPPING_EFFECT,             18, NORMAL,        80, 15
	move TAKE_DOWN,    HEAT_RUSH_EFFECT,            60, FIRE,         90, 20 ; -> HEAT RUSH
	move THRASH,       THRASH_PETAL_DANCE_EFFECT,   72, NORMAL,       90, 20
	move DOUBLE_EDGE,  RECOIL_EFFECT,          	   96,  NORMAL,       90, 10
	move TAIL_WHIP,    DEFENSE_DOWN1_EFFECT,         0, NORMAL,       90, 30
	move POISON_STING, POISON_SIDE_EFFECT2,         15, POISON,       90, 35
	move TWINEEDLE,    TWINEEDLE_EFFECT,            40, BUG,          90, 20 ; hits twice, 20% chance of poison
	move PIN_MISSILE,  TWO_TO_FIVE_ATTACKS_EFFECT,  15, BUG,          90, 20
	move LEER,         DEFENSE_DOWN1_EFFECT,         0, NORMAL,       90, 30
	move BITE,         FLINCH_SIDE_EFFECT1,         48, NORMAL,       90, 25
	move GROWL,        ATTACK_DOWN1_EFFECT,          0, NORMAL,       90, 40
	move ROAR,         ATTACK_DOWN_SIDE_EFFECT,     32, DRAGON,       90, 20
	move SING,         SLEEP_EFFECT,                 0, NORMAL,        50, 15
	move SUPERSONIC,   CONFUSION_EFFECT,             0, NORMAL,        50, 20
	move SONICBOOM,    FLINCH_SIDE_EFFECT1,         40, GHOST,        90, 15 ; priority move
	move DISABLE,      DISABLE_EFFECT,               0, NORMAL,        80, 20
	move ACID,         ACID_SIDE_EFFECT,            40, POISON,       90, 30
	move EMBER,        BURN_SIDE_EFFECT1,           32, FIRE,         90, 25
	move FLAMETHROWER, BURN_SIDE_EFFECT1,           76, FIRE,         90, 15
	move MIST,         MIST_EFFECT,                  0, ICE,          90, 30
	move WATER_GUN,    NO_ADDITIONAL_EFFECT,        32, WATER,        90, 25
	move HYDRO_PUMP,   NO_ADDITIONAL_EFFECT,       96,  WATER,         85, 10
	move SURF,         NO_ADDITIONAL_EFFECT,        76, WATER,        90, 15
	move ICE_BEAM,     FREEZE_SIDE_EFFECT1,         76, ICE,          90, 10
	move BLIZZARD,     FREEZE_SIDE_EFFECT1,        96,  ICE,           90,  5
	move PSYBEAM,      CONFUSION_SIDE_EFFECT,       52, PSYCHIC_TYPE, 90, 20
	move BUBBLEBEAM,   SPEED_DOWN_SIDE_EFFECT,      52, WATER,        90, 20
	move AURORA_BEAM,  ATTACK_DOWN_SIDE_EFFECT,     52, ICE,          90, 20
	move HYPER_BEAM,   HYPER_BEAM_EFFECT,          120, NORMAL,        85,  5
	move PECK,         NO_ADDITIONAL_EFFECT,        28, FLYING,       90, 35
	move DRILL_PECK,   FLINCH_SIDE_EFFECT2,         64, FLYING,       90, 20
	move SUBMISSION,   ATTACK_UP_SIDE_EFFECT,       48, FIGHTING,     90, 10
	move LOW_KICK,     FLINCH_SIDE_EFFECT2,         40, FIGHTING,     90, 20
	move COUNTER,      DRAIN_HP_EFFECT,             60, FIGHTING,     90, 10 ; -> DRAIN PUNCH
	move SEISMIC_TOSS, SPECIAL_DAMAGE_EFFECT,        1, FIGHTING,     90, 20
	move STRENGTH,     NO_ADDITIONAL_EFFECT,        64, FIGHTING,     90, 15
	move ABSORB,       DRAIN_HP_EFFECT,             24, GRASS,        90, 20
	move MEGA_DRAIN,   DRAIN_HP_EFFECT,             48, GRASS,        90, 10
	move LEECH_SEED,   LEECH_SEED_EFFECT,            0, GRASS,        90, 10
	move GROWTH,       GROWTH_EFFECT,                0, GRASS,        90, 10
	move RAZOR_LEAF,   NO_ADDITIONAL_EFFECT,        44, GRASS,        90, 25 ; high crit ratio
	move SOLARBEAM,    BURN_SIDE_EFFECT1,          88,  GRASS,        90, 10
	move POISONPOWDER, POISON_EFFECT,                0, POISON,        70, 35
	move STUN_SPORE,   PARALYZE_EFFECT,              0, GRASS,         70, 30
	move SLEEP_POWDER, SLEEP_EFFECT,                 0, GRASS,         70, 15
	move PETAL_DANCE,  THRASH_PETAL_DANCE_EFFECT,  96,  GRASS,        90, 20
	move STRING_SHOT,  SPEED_DOWN1_EFFECT,          40, BUG,          100, 40
	move DRAGON_RAGE,  NO_ADDITIONAL_EFFECT,        64, DRAGON,       90, 20
	move FIRE_SPIN,    TRAPPING_EFFECT,             20, FIRE,          80, 15
	move THUNDERSHOCK, PARALYZE_SIDE_EFFECT1,       32, ELECTRIC,     90, 30
	move THUNDERBOLT,  PARALYZE_SIDE_EFFECT1,       76, ELECTRIC,     90, 15
	move THUNDER_WAVE, PARALYZE_EFFECT,              0, ELECTRIC,     90, 20
	move THUNDER,      PARALYZE_SIDE_EFFECT1,      96,  ELECTRIC,      85, 10
	move ROCK_THROW,   NO_ADDITIONAL_EFFECT,        40, ROCK,         90, 15
	move EARTHQUAKE,   NO_ADDITIONAL_EFFECT,       80,  GROUND,       90, 10
	move FISSURE,      OHKO_EFFECT,                  1, GROUND,       100,  1
	move DIG,          CHARGE_EFFECT,               64, GROUND,       90, 10
	move TOXIC,        POISON_EFFECT,                0, POISON,        85, 10
	move CONFUSION,    CONFUSION_SIDE_EFFECT,       40, PSYCHIC_TYPE, 90, 25
	move PSYCHIC_M,    SPECIAL_DOWN_SIDE_EFFECT,    72, PSYCHIC_TYPE, 90, 10
	move HYPNOSIS,     SLEEP_EFFECT,                 0, PSYCHIC_TYPE,  60, 20
	move MEDITATE,     ATTACK_SPECIAL_SPEED_UP1,     0, PSYCHIC_TYPE, 90, 15
	move AGILITY,      SPEED_UP2_EFFECT,             0, PSYCHIC_TYPE, 90, 30
	move QUICK_ATTACK, NO_ADDITIONAL_EFFECT,        32, NORMAL,       90, 30 ; priority move
	move RAGE,         ATTACK_UP_SIDE_EFFECT,       48, DRAGON,       90, 20
	move TELEPORT,     TELEPORT_EFFECT,              0, PSYCHIC_TYPE, 90, 20
	move NIGHT_SHADE,  NO_ADDITIONAL_EFFECT,        52, GHOST,        90, 20
	move MIMIC,        MIMIC_EFFECT,                 0, NORMAL,       90, 10 ; now uses the mimic'd attack the same turn it's learned
	move SCREECH,      SCREECH_EFFECT,               0, GHOST,        90, 40 ; now has a SLEEP-prevention effect added
	move DOUBLE_TEAM,  EVASION_UP1_EFFECT,           0, NORMAL,       90, 15
	move RECOVER,      HEAL_EFFECT,                  0, PSYCHIC_TYPE, 90, 20
	move HARDEN,       DEFENSE_UP1_EFFECT,           0, ROCK,         90, 30
	move MINIMIZE,     EVASION_UP1_EFFECT,           0, NORMAL,       90, 20
	move SMOKESCREEN,  ACCURACY_DOWN1_EFFECT,        0, ROCK,         90, 20
	move CONFUSE_RAY,  CONFUSION_EFFECT,             0, GHOST,        90, 10
	move WITHDRAW,     WITHDRAW_EFFECT,              0, WATER,        90, 10
	move DEFENSE_CURL, DEFENSE_CURL_EFFECT,          0, NORMAL,       90, 15 ; makes super effective moves do normal damage
	move BARRIER,      DEFENSE_UP2_EFFECT,           0, GHOST,        90, 30
	move LIGHT_SCREEN, LIGHT_SCREEN_EFFECT,          0, PSYCHIC_TYPE, 90, 30
	move HAZE,         HAZE_EFFECT,                  0, POISON,       90, 30
	move REFLECT,      REFLECT_EFFECT,               0, ELECTRIC,     90, 20
	move FOCUS_ENERGY, FOCUS_ENERGY_EFFECT,          0, ELECTRIC,     90, 30
	move BIDE,         ATTACK_DEFENSE_UP1_EFFECT,    0, NORMAL,       90, 20
	move METRONOME,    METRONOME_EFFECT,             0, NORMAL,       90, 10
	move MIRROR_MOVE,  MIRROR_MOVE_EFFECT,           0, FLYING,       90, 10 ; priority move, always uses the previously used enemy move without restrictions
	move SELFDESTRUCT, EXPLODE_RECOIL_EFFECT,      140, FIRE,         90,  5 ; high recoil normally, original instant defeat effect and 250 power / half defense at low health.
	move EGG_BOMB,     NO_ADDITIONAL_EFFECT,       80,  DRAGON,       90, 10
	move LICK,         PARALYZE_SIDE_EFFECT1,       28, GHOST,        90, 30
	move SMOG,         POISON_SIDE_EFFECT2,         32, POISON,       90, 20
	move SLUDGE,       POISON_SIDE_EFFECT2,         72, POISON,       90, 20
	move BONE_CLUB,    FLINCH_SIDE_EFFECT1,         52, GROUND,       90, 20
	move FIRE_BLAST,   BURN_SIDE_EFFECT2,          96,  FIRE,          85, 10
	move WATERFALL,    FLINCH_SIDE_EFFECT2,         64, WATER,        90, 15
	move CLAMP,        TRAPPING_EFFECT,             20, WATER,         80, 15
	move SWIFT,        SWIFT_EFFECT,                48, ICE,          100, 20 ; priority move
	move SKULL_BASH,   JUMP_KICK_EFFECT,           80,  ROCK,          85, 10
	move SPIKE_CANNON, TWO_OR_THREE_ATTACKS_EFFECT, 34, ROCK,         90, 10
	move CONSTRICT,    SIPHON_SNAG_EFFECT,          60, ELECTRIC,     90, 20 ; -> SIPHON SNAG
	move AMNESIA,      SPECIAL_UP2_EFFECT,           0, PSYCHIC_TYPE, 90, 20
	move KINESIS,      FIREWALL_EFFECT,              0, FIRE,         90, 30 ; -> FIREWALL ; PureRGBnote: CHANGED: dedicated burn status move, 90 accuracy, no damage
	move SOFTBOILED,   HEAL_EFFECT,                  0, NORMAL,       90, 10
	move HI_JUMP_KICK, JUMP_KICK_EFFECT,           104, FIGHTING,      90, 10
	move GLARE,        PARALYZE_EFFECT,              0, NORMAL,       90, 30
	move DREAM_EATER,  DREAM_EATER_EFFECT,         80,  GHOST,        90, 15
	move POISON_GAS,   POISON_SIDE_EFFECT1,         48, POISON,       90, 20 ; high critical hit ratio
	move BARRAGE,      ATTACK_TWICE_EFFECT,         32, GHOST,        90, 20
	move LEECH_LIFE,   DRAIN_HP_EFFECT,             56, BUG,          90, 15
	move LOVELY_KISS,  SLEEP_EFFECT,                 0, PSYCHIC_TYPE,  70, 10
	move SKY_ATTACK,   RECOIL_EFFECT,          	   104, FLYING,       90, 10
	move TRANSFORM,    TRANSFORM_EFFECT,             0, NORMAL,       90, 10 ; priority move
	move BUBBLE,       SPEED_DOWN_SIDE_EFFECT,      16, WATER,        90, 30
	move DIZZY_PUNCH,  CONFUSION_BIG_SIDE_EFFECT,   72, FIGHTING,     90, 10
	move SPORE,        SLEEP_EFFECT,                 0, GRASS,        90, 15
	move FLASH,        FLINCH_SIDE_EFFECT1,         48, ELECTRIC,     90, 15 ; priority move
	move PSYWAVE,      SPECIAL_DOWN_SIDE_EFFECT,    24, PSYCHIC_TYPE, 90, 20
	move SPLASH,       SPLASH_EFFECT,                0, NORMAL,       90, 40
	move ACID_ARMOR,   ACID_ARMOR_EFFECT,            0, POISON,       90, 20 ; combined reflect and light screen effects in one move
	move CRABHAMMER,   NO_ADDITIONAL_EFFECT,        72, WATER,         90, 10 ; high critical hit ratio
	move EXPLOSION,    EXPLODE_RECOIL_EFFECT,      140, ROCK,         90,  5
	move FURY_SWIPES,  NO_ADDITIONAL_EFFECT,        32, GROUND,       90, 15 ; -> DUST CLAW
	move BONEMERANG,   BONEMERANG_EFFECT,           48, BONEMERANG_TYPE, 90, 10 ; hits twice, 30% chance to lower speed of opponent, can hit flying opponents
	move REST,         HEAL_EFFECT,                  0, PSYCHIC_TYPE, 90, 10
	move ROCK_SLIDE,   FLINCH_SIDE_EFFECT1,         64, ROCK,         90, 10
	move HYPER_FANG,   FLINCH_SIDE_EFFECT1,         64, NORMAL,        85, 15
	move SHARPEN,      ATTACK_ACCURACY_UP1_EFFECT,   0, NORMAL,       90, 30
	move CONVERSION,   CONVERSION_EFFECT,            0, TRI,          90,  5 ; Two modes, defense mode halves damage. Attack mode uses an attack that is super effective on the opponent.
	move TRI_ATTACK,   TRI_ATTACK_EFFECT,           72, TRI,          90, 10 ; 10% chance each of freeze/burn/paralysis, uses SPECIAL stat, NORMAL pokemon get STAB.
	move SUPER_FANG,   SUPER_FANG_EFFECT,            1, NORMAL,       90, 10 ; now does 2/3 of the opponents HP instead of 1/2
	move SLASH,        NO_ADDITIONAL_EFFECT,        56, NORMAL,       90, 20 ; high critical hit ratio
	move SUBSTITUTE,   SUBSTITUTE_EFFECT,            0, NORMAL,       90, 10
	move STRUGGLE,     BIG_RECOIL_EFFECT,           40, TYPELESS,     90, 10
	assert_table_length NUM_ATTACKS
