extends MarginContainer

func _ready():
	Globals.player_state = &"TOWN"
	
	if Globals.FIRST_BOOT == true:
		CharacterChanges.AddtoInventory(&"c0000", 15)
		Globals.FIRST_BOOT = false
		
	RefreshPage()
	
	%AnimationPlayer.play(&"fade_in")
	await %AnimationPlayer.animation_finished
	
func RefreshPage():
	if not PlayerData.party:
		%Dungeon.disabled = true
		%Refractory.disabled = true
		%Inn.disabled = true
		%Party.disabled = true
		%HireButton.grab_focus()
	else:
		%Dungeon.disabled = false
		%Refractory.disabled = false
		%Inn.disabled = false
		%Party.disabled = false
		%Dungeon.grab_focus()

	%Dungeon.focus_mode = Control.FOCUS_NONE if %Dungeon.disabled else Control.FOCUS_ALL
	%Refractory.focus_mode = Control.FOCUS_NONE if %Refractory.disabled else Control.FOCUS_ALL
	%Inn.focus_mode = Control.FOCUS_NONE if %Inn.disabled else Control.FOCUS_ALL
	%Party.focus_mode = Control.FOCUS_NONE if %Party.disabled else Control.FOCUS_ALL
	%HireButton.focus_mode = Control.FOCUS_NONE if %HireButton.disabled else Control.FOCUS_ALL
	
	
func _on_StartButton_pressed():
	if not PlayerData.party:
		Globals.system_message("Party has not yet been created")
		return
	else: 
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		get_tree().change_scene_to_file("res://Scenes/Battle Scenes/Combat.tscn")

func _on_OptionsButton_pressed():
	if not PlayerData.party:
		Globals.system_message("Party has not yet been created")
		return
	else: 
		get_tree().change_scene_to_file("res://Scenes/Quest Selection/QuestSelect.tscn")

func _on_QuitButton_pressed():
	var choice = await Globals.system_message_choice("Do you wish to save your game before quitting?", "Yes", "No")
	if choice == "left":
		await SaveandLoad.save_file()
		await SaveandLoad.autosave()
		get_tree().quit()
	if choice == "right":
		await SaveandLoad.autosave()
		get_tree().quit()
		


func _on_save_button_pressed():
	SaveandLoad.save_file()

func _on_load_button_pressed():
	SaveandLoad.load_file()
	RefreshPage()
	
func _on_hire_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Guild/CharacterCreate.tscn")

func _on_pause_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Other/PauseMenu/PauseMenu.tscn")

func _on_debug_pressed() -> void:
	for n in PlayerData.party:
		CharacterChanges.GainXP(n, 2000)


func _on_button_pressed() -> void:
	CharacterChanges.AddtoInventory(&"c0001", 50)
	CharacterChanges.AddtoInventory(&"c0002", 50)
	CharacterChanges.AddtoInventory(&"c0003", 50)
	CharacterChanges.AddtoInventory(&"c0004", 50)
	CharacterChanges.AddtoInventory(&"c0005", 50)
	CharacterChanges.AddtoInventory(&"i0001", 3)
	CharacterChanges.AddtoInventory(&"w0001", 1)
	CharacterChanges.AddtoInventory(&"w0002", 1)
	CharacterChanges.AddtoInventory(&"w0003a", 1)
	CharacterChanges.AddtoInventory(&"w0003b", 1)
	CharacterChanges.AddtoInventory(&"b0002", 1)
	CharacterChanges.AddtoInventory(&"h0002", 1)
	CharacterChanges.AddtoInventory(&"bp0001-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001a-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001b-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001c-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001d-dancer", 1)

func _on_refractory_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/ItemShop/ItemShopMenu.tscn")


func _on_button_2_pressed() -> void:
	CharacterChanges.AddtoInventory(&"c0000", 15)


func _on_inn_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/InnShop/InnShopMenu.tscn")


func _on_button_3_pressed() -> void:
	CutsceneDict.PlayDialogueCutscene(&"cs0002-ARIDentrance")


func _on_button_4_pressed() -> void:

	for i in 5:
		var newcharid
		var user_entered_name = "Big Fat Bun Tats"
		var user_selected_job = "0"
		if i == 1:
			user_entered_name = "Megumin"
			user_selected_job = "1"
		if i == 2:
			user_entered_name = "Kenshiro"
			user_selected_job = "2"
		if i == 3:
			user_entered_name = "Papi the Harpy"
			user_selected_job = "3"
		if i == 4:
			user_entered_name = "Gobblessed Tiddies"
			user_selected_job = "4"
		#look at current roster. Look at the last Character ID created and add +1 for the new character. Checks for empty roster. 
		if PlayerData.roster.size() == 0:
			newcharid = 0
		else:
			newcharid = int(PlayerData.roster.keys()[-1]) + 1
		
		#main function to add the new character using the Character ID generated above.
		PlayerData.roster[str(newcharid)] = {
			"name" = str(user_entered_name),
			"char_id" = str(newcharid),
			"job_id" = str(user_selected_job),
			"job_name" = JobDict.JobName(user_selected_job),
			"level" = 1,
			"row" = Entity.row_line.FRONT,
			"xp" = 0,
			"totalxp" = 0,
			"xpneeded" = Globals.STARTING_XP_NEEDED,
			"gear_statmods" = {},
			"stats" = JobDict.Starting_Stats(user_selected_job),
			"skill_levels" = {},
			"equipment" = {
			},
			"status" = {},
			"combatlabel" = null,
			"combatnode" = null
		}
		#give starting equipment
		CharacterChanges.add_equipment(newcharid, &"h0001", "roster")
		CharacterChanges.add_equipment(newcharid, &"b0001", "roster")
		
		var weapon = Weapon.new()
		var file : ItemClass = ItemDict.items_by_id.get(&"w0001")
		weapon.item_name = file.item_name
		weapon.item_id = file.item_id

		CharacterChanges.add_equipment(newcharid, weapon, "roster")
		
		CharacterChanges.AddtoInventory(&"c0005", 1)
		PlayerData.party[str(newcharid)] = PlayerData.roster[str(newcharid)]
		PlayerData.party_order.append(str(newcharid))
		#
		CharacterChanges.LearnSkill(PlayerData.party[str(newcharid)], &"POWERWORDKILL", 1)
		RefreshPage()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_start"):
		if PlayerData.party.is_empty():
			Globals.system_message("Create a Party first.")
		else:
			#TransitionScreen.transition()
			#await TransitionScreen.on_transition_finished
			get_tree().change_scene_to_file("res://Scenes/PauseMenu/PauseMenu.tscn") #player state is defined in Globals, and above in ready script


func _on_party_pressed() -> void:
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		get_tree().change_scene_to_file("res://Scenes/PauseMenu/PauseMenu.tscn")
