extends Node2D

signal confirmation

func load_party():
	for n in %PartyContainer.get_children():
		n.queue_free()

	var menu = load("res://Scenes/PauseMenu/PartyMenu.tscn")

	var inst_menu = await menu.instantiate()

	inst_menu.get_node("%SkillsandEquip").visible = false
	%PartyContainer.add_child(inst_menu)
	await Signal(inst_menu, &"added")
	await inst_menu.hide_buttons()

func add_loot(lines):
	%LootText.text = lines

func _on_confirm_button_pressed() -> void:
	emit_signal("confirmation")

func focusOK():
		%ConfirmButton.grab_focus()
