# DialogueOverlay.gd, attached to the CanvasLayer
extends CanvasLayer
var dialogue: Node
var TRANSITIONING: bool = false

var previous_focus : Node
signal line_advance_requested

var typing := false
var waiting_for_advance := false
var waiting_for_close = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true
	get_viewport().gui_release_focus()
	%Button.grab_focus()
	dialogue = %Dialogue
	
func close_dialogue() -> void:
	get_tree().paused = false
	queue_free()

func _on_button_pressed() -> void:
	Proceed()

func Proceed():
	if typing:
		typing = false
		dialogue.visible_characters = -1 # Show the whole line

	elif waiting_for_advance:
		line_advance_requested.emit()


func PlayDialogueCutscene(cutscene_id: StringName) -> void:
	var file: Cutscene = CutsceneDict.cutscenes_by_id.get(cutscene_id)
	
	if file.cutscene_type == CutsceneDict.type.NO_NPC:
		%"NPC-Sprite".visible = false
		%"NameTag".visible = false
	elif file.cutscene_type == CutsceneDict.type.NPC:
		pass #to be handled next

	var lines: Array = Get_Lines(cutscene_id)
	for i in range(lines.size()):
		await show_dialogue(lines[i])

		var is_last_line := i == lines.size() - 1
		if is_last_line:
			%Button.text = "CONCLUDE" 

		waiting_for_advance = true
		await line_advance_requested
		waiting_for_advance = false

		if is_last_line:
			close_dialogue()
			return

func Get_Lines(cutscene_id: StringName):
	return CutsceneDict.cutscenes_by_id.get(cutscene_id).lines

func show_dialogue(message: String) -> void:
	dialogue.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	dialogue.text = message
	dialogue.visible_characters = 0
	typing = true

	var character_count = dialogue.get_total_character_count()
	for i in range(character_count):
		if not typing:
			break

		dialogue.visible_characters = i + 1
		if i < character_count - 1:
			await get_tree().create_timer(CutsceneDict.DIALOGUE_SPEED).timeout

	typing = false
	dialogue.visible_characters = -1

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Proceed()
