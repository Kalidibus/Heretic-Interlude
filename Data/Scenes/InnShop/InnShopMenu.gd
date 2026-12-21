extends MarginContainer

func _ready() -> void:
	await load_party()
	UpdateDregs()
	%RestButton.grab_focus()

func InnCost():
	var costmod = 0
	for n in PlayerData.party:
		costmod += PlayerData.party[n]["level"]
	return  int(Globals.BASE_INN_COST * costmod)

func load_party():
	for n in %MenuContainer.get_children():
		n.queue_free()

	var partyblock = load("res://Scenes/End of Combat/EndCombatPartyBlock.tscn")
	
	for n in PlayerData.party_order:
		var char = PlayerData.party[n]
		var block = partyblock.instantiate()
		
		block.get_node("%Name").text = char["name"]
		block.get_node("%Class").text = char["job_name"]
		block.get_node("%XP").text = str(char["xp"])
		block.get_node("%XPtolevel").text = str(char["xpneeded"])
		block.get_node("%Lv").text = str(char["level"])
		block.get_node("%TextureRect").texture = load(JobDict.JobProfile(char["job_id"])) 
		
		block.get_node("%XPBar").max_value = char["xpneeded"]
		block.get_node("%XPBar").value = char["xp"]		

		var HP = PlayerData.GetStat(n, Entity.stat.HP)
		var HPmax = PlayerData.GetStat(n, Entity.stat.MAXHP)
		var MP = PlayerData.GetStat(n, Entity.stat.MP)
		var MPmax = PlayerData.GetStat(n, Entity.stat.MAXMP)
		
		block.get_node("%HP").text = str(HP) + "/" + str(HPmax)
		block.get_node("%MP").text = str(MP) + "/" + str(MPmax)
		block.get_node("%HPBar").max_value = HPmax
		block.get_node("%HPBar").value = HP
		block.get_node("%MPBar").max_value = MPmax
		block.get_node("%MPBar").value = MP
		
		block.get_node("%StatContainer").visible = false
		
		%MenuContainer.add_child(block)


func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")

func UpdateDregs():
	%PlayerDregsCount.text = str(PlayerData.inventory.get(&"c0000"))

func _on_rest_button_pressed() -> void:
	var cost = InnCost()
	
	if await Globals.system_message_choice("Rest and recover the party?\nCost: " + str(cost) +" "+ ItemDict.items_by_id.get(&"c0000").item_name, "Rest", "Cancel") == "left":
		if not PlayerData.inventory.has(&"c0000"):
			Globals.system_message("Not enough " + ItemDict.items_by_id.get(&"c0000").item_name)
		elif not PlayerData.inventory[&"c0000"] >= cost:
			Globals.system_message("Not enough " + ItemDict.items_by_id.get(&"c0000").item_name)
		else:
			for char in PlayerData.party:
				PlayerData.party[char]["stats"][Entity.stat.HP] = PlayerData.party[char]["stats"][Entity.stat.MAXHP]
				PlayerData.party[char]["stats"][Entity.stat.MP] = PlayerData.party[char]["stats"][Entity.stat.MAXMP]
			CharacterChanges.RemovefromInventory(&"c0000", cost)
			Globals.system_message("The party has been rested, and has recovered their strength to continue.")
			load_party() #change this to a nice animation for health refill at some point.
			UpdateDregs()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://Scenes/Start.tscn")
