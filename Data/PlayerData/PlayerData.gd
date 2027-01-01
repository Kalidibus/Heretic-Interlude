extends Node

var roster = {}
var party = {}
var party_order = []
var inventory: Dictionary[Variant, int] = {}
var unlocked_classes = ["0", "1", "2", "3", "4"] #this needs to be changed to an enum in the Job dictionary and referenced against that here. 
var completed_quests: Array[QuestManager.quest_type] = []

var blacksmith_inventory: Dictionary[StringName, int] = {
	&"i0001" : 10
	}




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func GetInvItemQty(itemid):
	if not inventory.has(itemid):
		return 0
	else:
		return inventory[itemid]

func IsClassUnlocked(jobid):
	if not unlocked_classes.has(str(jobid)):
		return 0
	else:
		return 1

func UnlockClass(jobid):
	unlocked_classes.append(str(jobid))

func GetStat(charid, stat):
	if party.has(charid): 
		return party[charid]["stats"][stat]
	else: 
		return roster[charid]["stats"][stat]
		
func KnownSkills(charid) -> Dictionary[SkillClass, int]:
	var skill_file_dict: Dictionary = {}
	
	for n in party[charid]["skill_levels"]:
		var skillfile: SkillClass = SkillDict.skills_by_id.get(n)
		skill_file_dict[skillfile] = party[charid]["skill_levels"][n]
	return skill_file_dict
	
	
func GetEquipment(charid) -> Dictionary:
	return party[charid]["equipment"]

func MovePartyMember(charid, direction):
	var index = party_order.find(charid)
	
	if direction == "up":
		if index > 0: 
			party_order.erase(charid)
			party_order.insert(index - 1, charid)
	elif direction == "down":
		if index < party_order.size() - 1: 
			party_order.erase(charid)
			party_order.insert(index + 1, charid)

func GetSkillLevel(inquired_char :Entity, skill : StringName) -> int: 
	for skills in party[inquired_char.charid]["skill_levels"]:
		if skills == skill:
			return party[inquired_char.charid]["skill_levels"][skills]
	return 0
