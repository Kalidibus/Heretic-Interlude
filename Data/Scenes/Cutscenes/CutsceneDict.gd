extends Node

const CUTSCENES_DIR := "res://Scenes/Cutscenes/Scene Files/"

var cutscenes_by_id: Dictionary = {}

func _ready() -> void:
	for path in _get_files_recursive(CUTSCENES_DIR):
		if path.get_extension() == "tres":
			var cutscene := load(path) as BlackScreenLines
			cutscenes_by_id[cutscene.cutscene_id] = cutscene
	print(cutscenes_by_id)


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
