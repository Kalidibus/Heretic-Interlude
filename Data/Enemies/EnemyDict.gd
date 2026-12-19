extends Node

enum zone {ARID, DEEP}

const MONSTER_DIR := "res://Enemies/Monsters"
var monsters_by_id: Dictionary = {}

const ENCOUNTERS_DIR := "res://Enemies/Encounters"
var encounters_by_id: Dictionary = {}

func _ready() -> void:
	for path in _get_files_recursive(MONSTER_DIR):
		if path.get_extension() == "tres":
			var monster := load(path) as MonsterClass
			monsters_by_id[monster.monster_id] = monster

	for path in _get_files_recursive(ENCOUNTERS_DIR):
		if path.get_extension() == "tres":
			var encounter := load(path) as EncounterClass
			encounters_by_id[encounter.encounter_id] = encounter


func _get_files_recursive(directory_path: String) -> Array[String]:
	var paths: Array[String] = []
	var directory := DirAccess.open(directory_path)

	for file_name in directory.get_files():
		paths.append(directory_path.path_join(file_name))
	for subdirectory in directory.get_directories():
		paths.append_array(
			_get_files_recursive(directory_path.path_join(subdirectory))
		)
	return paths

func GetEncounter(): # use this in the future to determine which zone / level / etc the enemies are.
	var encounter : EncounterClass 
	match QuestManager.current_zone:
		QuestManager.zones.ARID1:
			encounter = encounters_by_id.get(&"arid-1")
		QuestManager.zones.DEPTHS1:
			encounter = encounters_by_id.get(&"depths-1")
		_:
			return [&"mon-pylon"]
	return encounter.encounters.pick_random()

func GetStat(monid: StringName, stat: Entity.stat):
	return monsters_by_id.get(monid).stats[stat]

func GetAllStats(monid):
	return monsters_by_id.get(monid).stats

func GetName(monid):
	return monsters_by_id.get(monid).monster_name

func GetImage(monid):
	return monsters_by_id.get(monid).sprite
	
func GetRow(monid):
	return monsters_by_id.get(monid).row
