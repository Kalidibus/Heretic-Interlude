extends MarginContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%Exterminate.grab_focus()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")


func _on_exterminate_pressed() -> void:
	QuestManager.active_quest = QuestManager.quest_type.EXTERMINATE_3
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")


func _on_eradicate_pressed() -> void:
	QuestManager.active_quest = QuestManager.quest_type.EXTERMINATE_5
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")


func _on_assassinate_pressed() -> void:
	QuestManager.active_quest = QuestManager.quest_type.EXTERMINATE_1
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")
