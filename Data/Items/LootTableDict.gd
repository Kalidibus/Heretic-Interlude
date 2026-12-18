extends Node

@export var loottables: Array[LootTable]
const LOOT_TABLES_DIR := "res://Items/Loot Tables"

var loot_tables_by_id: Dictionary = {}


func _ready() -> void:
	for path in _get_files_recursive(LOOT_TABLES_DIR):
		if path.get_extension() == "tres":
			var table := load(path) as LootTable
			loot_tables_by_id[table.loot_table_id] = table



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
