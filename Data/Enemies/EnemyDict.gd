extends Node
#enum enemy {PYLON, BRAINROT, MISALIGNMENT, DISTRUST, FUNDAMENT}
#var enemydict 
enum zone {ARID, DEEP}
# Called when the node enters the scene tree for the first time.

const MONSTER_DIR := "res://Enemies"
var monsters_by_id: Dictionary = {}


func _ready() -> void:
	for path in _get_files_recursive(MONSTER_DIR):
		if path.get_extension() == "tres":
			var monster := load(path) as MonsterClass
			monsters_by_id[monster.monster_id] = monster

	##old method to be removed
	#enemydict = {
	#enemy.PYLON: {"id" = enemy.PYLON, "node" = %mon_pylon, "zone" = zone.ARID, "image" = "res://Assets/Enemies/Plyon.png"},
	#enemy.BRAINROT: {"id" = enemy.BRAINROT, "node" = %mon_brainrot, "zone" = zone.ARID, "image" = "res://Assets/Enemies/Brain Rot.png"},
	#enemy.MISALIGNMENT: {"id" = enemy.MISALIGNMENT, "node" = %mon_misalignment, "zone" = zone.ARID, "image" = "res://Assets/Enemies/Misalignment.png"},
	#enemy.DISTRUST: {"id" = enemy.DISTRUST, "node" = %mon_distrust, "zone" = zone.ARID, "image" = "res://Assets/Enemies/Distrust.png"},
	#enemy.FUNDAMENT: {"id" = enemy.FUNDAMENT, "node" = %mon_fundament, "zone" = zone.ARID, "image" = "res://Assets/Enemies/Fundament.png"}
	#}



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

func GetEncounter(area):
	return get_node(area).Encounters()
	
func GetStat(monid: StringName, stat: Entity.stat):
	return monsters_by_id.get(monid).stats[stat]

func GetAllStats(monid):
	return monsters_by_id.get(monid).stats

func GetName(monid):
	return monsters_by_id.get(monid).monster_name

#func GetNode(monid):
#	return enemydict[monid]["node"]

func GetImage(monid):
	return monsters_by_id.get(monid).sprite
	
func GetRow(monid):
	return monsters_by_id.get(monid).row
