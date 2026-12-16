extends Control

const DIALOGUE_SPEED = 0.04
const NEW_LINE_SPEED = 1

var TRANSITIONING: bool = false

var dialogue_label: Label
@onready var blackscreen_cutscene: PackedScene = preload("res://Scenes/Cutscenes/WhiteTextBlackBackground.tscn")
var screen: Node = null

func _ready() -> void:
	screen = blackscreen_cutscene.instantiate() #this will be controlled later
	add_child(screen)
	dialogue_label = screen.get_node("%Dialogue")
	
	for line :String in Get_Lines():
		await show_dialogue(line)
		await get_tree().create_timer(NEW_LINE_SPEED).timeout
	
	var animation = screen.get_node("%AnimationPlayer")
	animation.play("fade_out")
	await animation.animation_finished
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")
	
func Get_Lines():
	return CutsceneDict.cutscenes_by_id.get(&"c001-opening").lines
	
func show_dialogue(message: String) -> void:
	dialogue_label.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	dialogue_label.text = message
	dialogue_label.visible_characters = 0

	for i in range(message.length()):
		dialogue_label.visible_characters = i + 1
		await get_tree().create_timer(DIALOGUE_SPEED).timeout

func _unhandled_input(event: InputEvent) -> void:
	if TRANSITIONING == true:
		return
	else:
		if event.is_action_pressed("ui_cancel"):
			TRANSITIONING = true
			TransitionScreen.black_transition()
			await TransitionScreen.on_transition_finished
			get_tree().change_scene_to_file("res://Scenes/Start.tscn")
