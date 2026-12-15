extends MarginContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("fade_in_boot")
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished
	if Globals.FIRST_BOOT:
		get_tree().change_scene_to_file("res://Scenes/Cutscenes/Cutscenes.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/Start.tscn")


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if Globals.DEBUG_MODE == true:
			if Globals.FIRST_BOOT:
				get_tree().change_scene_to_file("res://Scenes/Cutscenes/Cutscenes.tscn")
			else:
				get_tree().change_scene_to_file("res://Scenes/Start.tscn")
