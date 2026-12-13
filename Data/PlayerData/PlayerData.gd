extends Node

var roster = {}
var party = {}
var party_order = []
var inventory: Dictionary[StringName, int] = {}
var unlocked_classes = ["0", "1", "2", "3", "4"] #this needs to be changed to an enum in the Job dictionary and referenced against that here. 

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
		
func KnownSkills(charid):
	return party[charid]["skill_levels"].keys()

func GetEquipment(charid):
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

func GetSkillLevel(char :Entity, skill : SkillClass) -> int: 
	for skills in party[char.charid]["skill_levels"]:
		if skills.skill_id == skill.skill_id:
			return party[char.charid]["skill_levels"][skills]
	return 0
