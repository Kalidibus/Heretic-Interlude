extends Node

enum type {BLACKSCREEN, NO_NPC, NPC}
@onready var blackscreen_cutscene: PackedScene = preload("res://Scenes/Cutscenes/WhiteTextBlackBackground.tscn")
@onready var popup_cutscene: PackedScene = preload("res://Scenes/Cutscenes/DialoguePopup.tscn")

const BLACKSCREEN_DIALOGUE_SPEED = 0.04 # Lower is faster
const DIALOGUE_SPEED = 0.02
const NEW_LINE_SPEED = 1

const CUTSCENES_DIR := "res://Scenes/Cutscenes/Scene Files/"

var cutscenes_by_id: Dictionary = {}

func _ready() -> void:
	for path in _get_files_recursive(CUTSCENES_DIR):
		if path.get_extension() == "tres":
			var cutscene := load(path) as Cutscene
			cutscenes_by_id[cutscene.cutscene_id] = cutscene
func CheckforCutscene():
	#### TBD
	PlayDialogueCutscene(&"cs0002-ARIDentrance")
	
	
func PlayDialogueCutscene(cutscene_id: StringName):
	var overlay = popup_cutscene.instantiate()
	
	overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().current_scene.add_child(overlay)
	overlay.previous_focus = get_viewport().gui_get_focus_owner()
	overlay.PlayDialogueCutscene(cutscene_id)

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
