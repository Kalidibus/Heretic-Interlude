extends MarginContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%ARID1.grab_focus()

func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")

func _on_depths_1_pressed() -> void:
	QuestManager.current_zone = QuestManager.zones.DEPTHS1
	QuestManager.StartNewQuest(QuestManager.quest_type.EXTERMINATE_3)
	QuestManager.quest_level_mod = 10

	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")


func _on_arid_1_pressed() -> void:
	QuestManager.current_zone = QuestManager.zones.ARID1
	QuestManager.StartNewQuest(QuestManager.quest_type.EXTERMINATE_3)
	QuestManager.quest_level_mod = 0

	
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")


func _on_arid_2_pressed() -> void:
	QuestManager.active_quest = QuestManager.quest_type.EXTERMINATE_5
	QuestManager.quest_level_mod = 10
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")


func _on_arid_3_pressed() -> void:
	QuestManager.active_quest = QuestManager.quest_type.EXTERMINATE_5
	QuestManager.quest_level_mod = 20
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")
