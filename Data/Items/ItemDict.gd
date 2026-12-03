extends Node

@export var items: Array[ItemClass]
const ITEMS_DIR := "res://Items/Item Files"

var items_by_id: Dictionary = {}


func _ready() -> void:
	for path in _get_files_recursive(ITEMS_DIR):
		if path.get_extension() == "tres":
			var item := load(path) as ItemClass
			items_by_id[item.item_id] = item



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


func get_item(id: StringName) -> ItemClass:
	return items_by_id.get(id)

func get_item_name(id: StringName) -> ItemClass:
	return items_by_id.get(id).item_name
