extends Monster

func _ready():
	charname = "Fundament"
	reward_xp = Globals.RNG_range(10, 20)
	#loot_table = {
	#	&"c0004": 10,
	#	&"w0003a": 20,
	#	&"w0003b": 20,
	#	&"w0003c": 20,
	#	&"w0003d": 20,
	#	&"bp0001a-dancer": 5,
	#	&"bp0001b-dancer": 5}
	#roll_count = Globals.ROLL_COUNT
	
	enemy = true
	row = row_line.FRONT
	stats = {
		stat.MAXHP: 30,
		stat.HP: 30,
		stat.MAXMP: 5,
		stat.MP: 5,
		stat.STR: 5,
		stat.DEF: 10,
		stat.DEX: 5,
		stat.FTH: 5,
		stat.INT: 18,
		stat.SPD: 8,
		stat.RES: 10,
		stat.ACC: 3,
		stat.EVD: 5,
		stat.CRIT: 5,
		stat.CRITDMG: 1.5
		}
	statres = {
		status_effects.POISON: 10,
		status_effects.STUN: 50,
		status_effects.BURN: 20,
		status_effects.BLIND: 20,
		status_effects.SEAL: 10
		}
	damageres = {
		damage_type.IMPACT: -10,
		damage_type.SLASH: 30,
		damage_type.PIERCE: 30,
		damage_type.FEL: -15,
		damage_type.INFERNAL: 5,
		damage_type.LEVIN: -30,
		damage_type.DEEP: 30,
		damage_type.ERDE: 5,
		damage_type.VIRTUOS: 0,
		damage_type.TRUE: 0
		}
	weapontype = damage_type.IMPACT

func AttackList(rng):
	if rng <= 40: return SkillDict.get_skill_action(&"ATTACK")
	elif rng <= 80: return SkillDict.get_skill_action(&"distrust-s01")
	elif rng <= 100: return SkillDict.get_skill_action(&"distrust-s02")
