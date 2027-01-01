extends MarginContainer

var UNCOMMON_ITEM_COLOUR: Color = Color("0c7fa2ff")
var RARE_ITEM_COLOUR: Color = Color("d87138ff")
var LEGENDARY_ITEM_COLOUR: Color = Color("f660ffff")
var MISSION_END_COLOURS: Color = Color("794c29")

var leave_flag: bool = false

func _ready() -> void:
	for n in %PartyContainer.get_children():
		n.queue_free()
	
	await CheckifMissionEnd()
	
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

		
		block.get_node("%STR_stat").text = str(PlayerData.GetStat(n, Entity.stat.STR))
		block.get_node("%DEF_stat").text = str(PlayerData.GetStat(n, Entity.stat.DEF))
		block.get_node("%INT_stat").text = str(PlayerData.GetStat(n, Entity.stat.INT))
		block.get_node("%RES_stat").text = str(PlayerData.GetStat(n, Entity.stat.RES))
		block.get_node("%FTH_stat").text = str(PlayerData.GetStat(n, Entity.stat.FTH))
		block.get_node("%EVD_stat").text = str(PlayerData.GetStat(n, Entity.stat.EVD))
		block.get_node("%SPD_stat").text = str(PlayerData.GetStat(n, Entity.stat.SPD))
		
		%PartyContainer.add_child(block)
		
	#quick pause
	add_loot()
	await get_tree().create_timer(0.2).timeout
	%ConfirmButton.grab_focus()
	count_up(0, Globals.queuedxp)
	await get_tree().create_timer(0.3).timeout
	reward_XP()
		
func reward_XP() -> void:
	var xp_reward: int = Globals.queuedxp

	for n in PlayerData.party:
		CharacterChanges.GainXP(n, xp_reward)

	var party_members := %PartyContainer.get_children()

	for i in party_members.size():
		process_member_xp(party_members[i], xp_reward)

		if i < party_members.size() - 1:
			await get_tree().create_timer(0.2).timeout


func process_member_xp(n: Node, xp_reward: int) -> void:
	var xp_bar: Range = n.get_node("%XPBar")
	var total_xp_to_gain: float = xp_bar.value + xp_reward

	while total_xp_to_gain >= xp_bar.max_value:
		var threshold: float = xp_bar.max_value

		await animate_xp_segment(xp_bar, xp_bar.value, threshold, n)

		total_xp_to_gain -= threshold
		xp_bar.value = 0
		xp_bar.max_value = int(xp_bar.max_value * Globals.XP_LEVELLING_CURVE_MODIFIER)

		var current_level := int(n.get_node("%Lv").text)
		n.get_node("%Lv").text = str(current_level + 1)
		n.get_node("%XPtolevel").text = str(int(xp_bar.max_value))
		
	if total_xp_to_gain > 0:
		await animate_xp_segment(
			xp_bar,
			xp_bar.value,
			total_xp_to_gain,
			n
		)

func add_loot():
	#adds all loot from last battle to the end of combat screen
	if Globals.queuedloot.is_empty():
		Globals.system_message("Nothing Found...")
		return

	#sort items by rarity so they get displayed in descending order with rarest stuff on top.
	var sorted_items: Array = Globals.queuedloot.keys()
	sorted_items.sort_custom(func(a, b):
		return ItemDict.items_by_id.get(a).item_rarity > ItemDict.items_by_id.get(b).item_rarity
	)

	for item_id: StringName in sorted_items:
		var item: ItemClass = ItemDict.get_item(item_id)
		var item_name: String = item.item_name if item != null else str(item_id)
		var label = Label.new()
		label.text = "%s x%d" % [item_name, Globals.queuedloot[item_id]]
		
		#assign colour based on item rarity
		if item.item_rarity == ItemClass.rarity.uncommon:
			label.add_theme_color_override("font_color", UNCOMMON_ITEM_COLOUR)
		elif item.item_rarity == ItemClass.rarity.rare:
			label.add_theme_color_override("font_color", RARE_ITEM_COLOUR)
		elif item.item_rarity == ItemClass.rarity.legendary:
			label.add_theme_color_override("font_color", LEGENDARY_ITEM_COLOUR)
	
		%LootContainer.add_child(label)
	
	Globals.queuedloot = {}

func _on_confirm_button_pressed() -> void:
	#reset QueuedXP for next battle
	Globals.queuedxp = 0
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	
	if leave_flag == false:
		await QuestManager.BattleWon()
		get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/Start.tscn")

func focusOK():
		%ConfirmButton.grab_focus()


func count_up(current_xp, xp_to_gain) -> void:
	var tween := create_tween()
	tween.tween_method(
		Callable(self, "_set_xp_number"),
		current_xp,
		(current_xp + xp_to_gain),
		0.5
	)
func animate_xp_segment(
	xp_bar: Range,
	from_xp: float,
	to_xp: float,
	current_node: Node
) -> void:
	var tween := create_tween()
	tween.set_parallel()
	tween.tween_method(
		Callable(self, "_set_single_xp_number").bind(current_node),
		from_xp,
		to_xp,
		0.25
	)
	tween.tween_property(xp_bar, "value", to_xp, 0.25)
	await tween.finished

func _set_xp_number(value: float) -> void:
	%TotalXPNo.text = str(int(value))

func _set_single_xp_number(value: float, current_node: Node) -> void:
	current_node.get_node("%XP").text = str(int(value))

func CheckifMissionEnd():
	if QuestManager.active_quest == QuestManager.quest_type.COMPLETE:
		leave_flag = true
		
		Globals.queuedxp = Globals.missionbonusxp
		Globals.queuedloot = Globals.missionloot
		%HeaderText.text = "MISSION COMPLETE"
		%HeaderText.add_theme_color_override("font_color", MISSION_END_COLOURS)
		%TotalorBonusXP.text = "BONUS XP: "
		%TotalorBonusXP.add_theme_color_override("font_color", MISSION_END_COLOURS)
		
		%LootText.text = "TOTAL CLAIMED THIS MISSION\n"
		%LootText.add_theme_color_override("font_color", MISSION_END_COLOURS)
		
		%BonusLootText.visible = true
		
		var bonus_loot :Dictionary = QuestManager.BonusLoot()
		
		var sorted_items: Array = bonus_loot.keys()
		sorted_items.sort_custom(func(a, b):
			return ItemDict.items_by_id.get(a).item_rarity > ItemDict.items_by_id.get(b).item_rarity
		)

		for item_id in sorted_items:
			var item
			var item_name: String
			var rarity: ItemClass.rarity
			
			if item_id is StringName:
				item = ItemDict.get_item(item_id)
				item_name = ItemDict.get_item(item_id).item_name
				rarity = item.item_rarity
			elif item_id is Weapon:
				item = item_id
				item_name = ItemDict.get_item(item_id.item_id).item_name
				rarity = ItemDict.get_item(item_id.item_id).item_rarity
				
			var label = Label.new()
			label.text = "%s x%d" % [item_name, bonus_loot[item_id]]
			
			#assign colour based on item rarity
			if rarity == ItemClass.rarity.uncommon:
				label.add_theme_color_override("font_color", UNCOMMON_ITEM_COLOUR)
			elif rarity == ItemClass.rarity.rare:
				label.add_theme_color_override("font_color", RARE_ITEM_COLOUR)
			elif rarity == ItemClass.rarity.legendary:
				label.add_theme_color_override("font_color", LEGENDARY_ITEM_COLOUR)
		
			%BonusLootContainer.add_child(label)
		QuestManager.active_quest = QuestManager.quest_type.NONE
		Globals.missionbonusxp = 0
		Globals.missionloot = {}
