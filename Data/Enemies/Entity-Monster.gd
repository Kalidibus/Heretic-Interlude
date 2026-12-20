extends Entity
class_name Monster

var monsterfile: MonsterClass
var reward_xp
var target
var attack_list

var money_drop: float = 0.2

func _ready():
	enemy = true
	weapontype = damage_type.IMPACT

func DecideTurnandTarget():
	var mon_action = ActionforQueue.new()
	mon_action.owner = self
	
	if enemy == true: 
		mon_action.target = DecideTarget()
	var rng = Globals.RNG()
	mon_action.action = AttackList(rng)
	
	return mon_action

func AttackList(rng):
	for option: StringName in attack_list:
		if rng <= attack_list[option]: return SkillDict.get_skill_action(option)

#loot_table and roll_count are defined on individual monster scripts
func LootRolls():

	var earned_loot = {}
	var loot_table: Dictionary
	if monsterfile.unique_loot_table == true:
		loot_table = monsterfile.loot_table
	else:
		loot_table = QuestManager.enemy_loot_table

	var loot_options = loot_table.keys()
	loot_options.sort_custom(func(a, b):
		return loot_table[a].y < loot_table[b].y
	)

	var rng = Globals.RNG()
	for loot: StringName in loot_options:
		if rng <= loot_table[loot].y:
			earned_loot[loot] = loot_table[loot].x
			break

	earned_loot[&"c0000"] = Globals.RNG_range(monsterfile.money_reward_range.y, monsterfile.money_reward_range.x)

	return earned_loot

func DecideTarget():
	#checks for the status_effects.MARKED status, which is used by provoke abilities, or can also be used by enemies to designate one target to destroy
	#markedamount is the variable on the target which shows the chance of skipping the normal aggro calculation. 
	var rng = Globals.RNG()
	var targetlist = []
		
	for n in get_party_targets():
		if n.stats[stat.HP] != 0:
			targetlist.append(n)
	
	for n in targetlist:
		if n.status.has(status_effects.MARKED):
			if rng <= n.markedamount: return n
	
	var total_hate = 0
	
	for n in targetlist:
		total_hate += n.HATE
		n.ref_hate = total_hate
		
	rng = randf_range(0, total_hate)
	
	for n in targetlist:
		if (n.ref_hate > rng) and n.stats[stat.HP] != 0:
			return n
