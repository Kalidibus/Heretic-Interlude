extends Resource
class_name Cutscene

@export var cutscene_id: StringName
@export var cutscene_type: CutsceneDict.type
@export_multiline var lines: Array [String] = []
@export_multiline var spoken_lines: Dictionary[String, String] = {}
