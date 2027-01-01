extends Node
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

#Function receives the ID of character who's equipping an item, the slot, and the item ID.
#Equips it and moves anything already in the slot to inventory space.
#location is not the slot, it's roster / party
func add_equipment(charid, add_eqp, location) -> void:
	var character = PlayerData.get(location)[str(charid)]
	var equipment_file: ItemClass 
	print("added eqp" + str(add_eqp))
	if add_eqp is Weapon:
		equipment_file = ItemDict.items_by_id.get(add_eqp.item_id)
	else:
		equipment_file = ItemDict.items_by_id.get(add_eqp)
	
	if character["equipment"].get(equipment_file.item_slot) != null:
		await remove_equipment(charid, character["equipment"].get(equipment_file.item_slot), location)
	character["equipment"][equipment_file.item_slot] = add_eqp
	RemovefromInventory(add_eqp, 1)
	
	#apply stat bonuses from gear to character in the party. 
	if add_eqp is Weapon:
		var stats: Dictionary[Entity.stat, int] = ItemDict.ReturnWeaponStatDict(add_eqp)
		print(stats)
		for i in stats:
			character["stats"][i] += stats[i]
	else:
		var gear_stats : Dictionary = equipment_file.stat_modifiers
		for n in gear_stats:
			character["stats"][n] += gear_stats[n]

	#apply gear skills to character in the party.
	var gear_skills: Dictionary
	if add_eqp is Weapon:
		gear_skills = ItemDict.items_by_id.get(add_eqp.item_id).granted_ability_ids
	else:
		gear_skills = ItemDict.items_by_id.get(add_eqp).granted_ability_ids
	for skill_id in gear_skills:
		await LearnSkill(character, skill_id, gear_skills[skill_id])

func remove_equipment(charid, remove_eqp, location) -> void:
	var character = PlayerData.get(location)[str(charid)]
	var equipment_file: ItemClass 
	
	if remove_eqp is Weapon:
		equipment_file = ItemDict.items_by_id.get(remove_eqp.item_id)
	else:
		equipment_file = ItemDict.items_by_id.get(remove_eqp)
	
	character["equipment"].erase(equipment_file.item_slot)
	AddtoInventory(remove_eqp, 1)
	
	#remove stat bonuses from gear to character in the party. 
	if remove_eqp is Weapon:
		var stats: Dictionary[Entity.stat, int] = ItemDict.ReturnWeaponStatDict(remove_eqp)
		print(stats)
		for i in stats:
			character["stats"][i] -= stats[i]
	else:
		var gear_stats : Dictionary = equipment_file.stat_modifiers
		for n in gear_stats:
			character["stats"][n] -= gear_stats[n]
	
	var gear_skills: Dictionary
	if remove_eqp is Weapon:
		gear_skills = ItemDict.items_by_id.get(remove_eqp.item_id).granted_ability_ids
	else:
		gear_skills = ItemDict.items_by_id.get(remove_eqp).granted_ability_ids
	for n in gear_skills:
		RemoveSkill(character["char_id"], n, gear_skills[n])

func AddtoInventory(item, qty: int) -> void:
	if not PlayerData.inventory.has(item):
		PlayerData.inventory[item] = qty
	else:
		PlayerData.inventory[item] += qty

func RemovefromInventory(item, qty: int):
		if PlayerData.inventory.has(item):
			PlayerData.inventory[item] = max(0, PlayerData.inventory[item] - qty)
			if PlayerData.inventory[item] == 0:
				PlayerData.inventory.erase(item)

func GainXP(charid, xp):
	charid = str(charid)
	PlayerData.party[charid]["xp"] += xp
	PlayerData.party[charid]["totalxp"] += xp
	LevelUpCheck(charid)

func LoseXP(charid, xp):
	charid = str(charid)
	PlayerData.party[charid]["xp"] -= xp
	PlayerData.party[charid]["totalxp"] -= xp

func LevelUpCheck(charid):
	var xp = PlayerData.party[charid]["xp"]
	var xpneeded = PlayerData.party[charid]["xpneeded"]

	if xp >= xpneeded:
		LevelUp(charid)
		return true
	else:
		return false

func LevelUp(charid):
	var stats = PlayerData.party[charid]["stats"]
	var jobid = PlayerData.party[charid]["job_id"]
	
	#increase Level
	PlayerData.party[charid]["level"] += 1 
	#reset xp for next level
	PlayerData.party[charid]["xp"] -= int(PlayerData.party[charid]["xpneeded"])
	#increase XP needed for next level
	PlayerData.party[charid]["xpneeded"] = int(PlayerData.party[charid]["xpneeded"]*Globals.XP_LEVELLING_CURVE_MODIFIER)
	

	
	#get Ruinous Citrine for skill upgrading
	CharacterChanges.AddtoInventory(&"c0005", 1)
	
	#increase stats
	for n in stats:
		if n == Entity.stat.CRIT or n == Entity.stat.CRITDMG or n == Entity.stat.HATE: pass
		if n == Entity.stat.HP or n == Entity.stat.MP or n == Entity.stat.MAXHP or n == Entity.stat.MAXMP:
			PlayerData.party[charid]["stats"][n] = int(stats[n] * JobDict.StatScaling(jobid, n)) + Globals.HPMP_STATMOD_PLAYERS
		else: 
			PlayerData.party[charid]["stats"][n] = int(stats[n] * JobDict.StatScaling(jobid, n)) + 1
	
	#Fill up HP / MP
	PlayerData.party[charid]["stats"][Entity.stat.HP] = PlayerData.party[charid]["stats"][Entity.stat.MAXHP]
	PlayerData.party[charid]["stats"][Entity.stat.MP] = PlayerData.party[charid]["stats"][Entity.stat.MAXMP]
	
	#check for multiple level ups in case of huge XP gain
	LevelUpCheck(charid)

func LearnSkill(character, skill_id, skill_level: int = 1):
	if not character["skill_levels"].has(skill_id):
		character["skill_levels"][skill_id] = skill_level
	else:
		character["skill_levels"][skill_id] += skill_level

func RemoveSkill(character: Dictionary, skillid, level: int = 1) -> void:
	if not character["skill_levels"].has(skillid):
		return

	character["skill_levels"][skillid] -= level

	if character["skill_levels"][skillid] <= 0:
		character["skill_levels"].erase(skillid)
