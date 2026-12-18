extends Node

@onready var party = PlayerData.party
@onready var enemies = {}

var active_character

var auras: Array[SkillActions] = [] #Whenever a skill is initiated, whether as a passive or on usage, if it needs to perform further actions during a round - store it here.

#var partylist = []
#var battlers = []

signal AttackList
signal update_players
signal player_turns_selected
signal all_turns_selected
signal combat_won

#this should change depending on the level entered. Can have this as an input.
var currentzone = &"arid"

func _ready():
	enemies = EnemyDict.GetEncounter(currentzone)
	await $CombatGUI.CreatePartyLabels(party)
	await CreateNodes(party, enemies) #Enemy labels are created individually in this transaction.
	await CombatStartPassives()
	MainBattleLoop()
	

func CreateNodes(party, enemy_array):
	for n in party:
		var node = Entity.new() #JobDict.JobNode(party[n]["job_id"]).duplicate()
		node.charid = n
		node.stats = party[n]["stats"]
		for gear_stat in party[n]["gear_statmods"]:
			node.gear_statmods[gear_stat] = party[n]["gear_statmods"][gear_stat]
		node.charname = party[n]["name"]
		node.combatlabel = party[n]["combatlabel"]
		node.row = party[n]["row"]
		%Party.add_child(node)
		%SignalBus.ConnectSignals(node)
		party[n]["combatnode"] = node

	for monster_id :StringName in enemy_array:
			var enemy:  MonsterClass = EnemyDict.monsters_by_id.get(monster_id)
			var enode = Monster.new()
			
			enode.monsterfile = enemy
			enode.charname = enemy.monster_name
			enode.attack_list = enemy.attack_list
			var instance_stats: Dictionary[Entity.stat, int] = {}
			var quest_level : int = QuestManager.quest_level_mod + enemy.level
			for stat : Entity.stat in enemy.stats:
				if stat == Entity.stat.HP or stat == Entity.stat.MAXHP or stat == Entity.stat.MP or stat == Entity.stat.MAXMP:
					instance_stats[stat] = (enemy.stats[stat] + int(quest_level * 1.1))*10 
				else:
					instance_stats[stat] = enemy.stats[stat] + int(quest_level * 1.1) 
			
			enode.stats = instance_stats # include level scaling mechanics here.
			enode.charid = monster_id
			%Enemies.add_child(enode)
			%SignalBus.ConnectSignals(enode)

			enode.combatlabel = $CombatGUI.CreateEnemyLabel(enode)

func CombatStartPassives():
	var p = %Party.get_children()
	var e = %Enemies.get_children()
	
	
	for passive_owner:Entity in %Party.get_children():
		print(passive_owner)
		for skill :SkillClass in PlayerData.KnownSkills(passive_owner.charid):
			var skillaction = SkillDict.skill_actions_by_id.get(skill.skill_action)
			skillaction.Combat = self
			skillaction.CombatGUI = %CombatGUI
			await skillaction.combat_start(passive_owner, p, e)
	
func MainBattleLoop():
	await get_tree().create_timer(0.1).timeout
	
	PartyTurnOrder()
	EnemyTurnOrder()

	await self.all_turns_selected

	%ActionQueue.PlayRound()

func PartyTurnOrder(): #next to fix
	var count = 0
	var combatover = false
	
	for n in auras: await n.on_beginning_of_round()
	
	while count < %Party.get_children().size():
		var active_char_label = %PlayerGUI.get_child(count)
		var charid = active_char_label.charid
		active_character = PlayerData.party[charid]["combatnode"]
		if CheckWin() == true: # for death from DoTs during player turn
			combatover = true #used to stop combat when one side dead
			break
		elif active_character.stats[Entity.stat.HP] == 0: 
			count += 1
		elif active_character["status"].has(Entity.status_effects.STUN):
			active_character.Turn()
			count += 1
		else:
			%CombatGUI.Selector(active_char_label.get_node("%BG").global_position)
			%CombatGUI.SetCharaSplash(PlayerData.party[active_character.charid]["job_id"])
			active_character.Turn()
			%Menu.visible = true
			%CombatGUI.AttackFocus()
			
			count += 1
			await %CombatGUI.turn_selected
			%CombatGUI.ClearCharaSplash()
			%Menu.visible = false
			
	#active_character = null #resetting to avoid visual errors
	%Selector.visible = false
	if combatover == false: emit_signal("player_turns_selected") #as long as combat hasn't been stopped, start the next turn

func EnemyTurnOrder():
	await self.player_turns_selected
	for n : Monster in %Enemies.get_children():
		var mon_action = await n.DecideTurnandTarget()
		print(n.charname)
		print(mon_action)
		#second var is a skillaction
		%CombatGUI.QueueAction(n, mon_action.action, mon_action.target)

	emit_signal("all_turns_selected")

func CheckWin(): #checked each turn by the ActionQueue
	var enemylist = %Enemies.get_children()
	var partylist = %Party.get_children()
	emit_signal("update_players")

	var count = 0
	for n in partylist:
		if n.stats[Entity.stat.HP] == 0:
			count += 1
		if count == partylist.size(): 
			lose()
			return true
	
	var ecount = 0
	for m in enemylist:
		if m.stats[Entity.stat.HP] == 0:
			ecount += 1
		if ecount == enemylist.size(): 
			win()
			return true

func win():
	#Globals.system_message("MANIFESTATIONS SLAIN")
	%Menu.visible = false

	
	#Get Loot
	var total_loot: Dictionary[StringName, int] = {}
	
	for n in %Enemies.get_children():
		var loot = n.LootRolls()
		for item_id: StringName in loot:
			var quantity: int = loot[item_id]
			total_loot[item_id] = total_loot.get(item_id, 0) + quantity
			CharacterChanges.AddtoInventory(item_id, quantity)
			
	#Calculate XP to gain. Queue it in Globals, and display / reward it in the end of combat screen.
	var total_xp :int = 0
	for n in %Enemies.get_children():
		total_xp += Globals.RNG_range(n.monsterfile.xp_reward_range.y, n.monsterfile.xp_reward_range.x) * n.monsterfile.level
	
	#queue up to handle on the end of combat screen
	Globals.queuedxp = int(total_xp * Globals.XP_MODIFIER)
	Globals.queuedloot = total_loot
	
	Globals.missionbonusxp += int(Globals.queuedxp * Globals.BONUSXPMODIFIER)
	for n in Globals.queuedloot:
		if Globals.missionloot.has(n):
			Globals.missionloot[n] += Globals.queuedloot[n]
		else:
			Globals.missionloot[n] = Globals.queuedloot[n]
	
	#Update MP / HP
	for n in PlayerData.party:
		for node in %Party.get_children():
			if node.charid == n: 
				PlayerData.party[n]["stats"] = node.stats
				PlayerData.party[n]["row"] = node.row

	await Globals.system_message_no_button("MANIFESTATIONS SLAIN", 1.5)
	
	SaveandLoad.autosave()
	
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/End of Combat/EndOfCombat.tscn")


func lose():
	Globals.system_message("Evil has managed to triumph. The Sea of Revalations overflows upon this earth unchecked")
	%Menu.visible = false
	await get_tree().create_timer(2.5).timeout
	SaveandLoad.autosave()
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")
	
func _on_flee_pressed() -> void:
	if await Globals.system_message_choice("Attempt to Flee this Battle?", "Flee", "Cancel") == "left":
		var flee_roll = Globals.RNG()
		if flee_roll <= Globals.FLEE_CHANCE:
			Globals.system_message_no_button("Escape Successful!", 1.5)
			await get_tree().create_timer(1.75).timeout
			TransitionScreen.transition()
			await TransitionScreen.on_transition_finished
			get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")
		else:
			Globals.system_message("Escape failed.")
			%CombatGUI.emit_signal("turn_selected")

func AurasCheck(result:ActionResult):
		#Checks ActionResult for miss / crit etc and passes to auras for next action
	if result.missed == true:
		for n:SkillActions in auras: 
			await n.on_miss(result)
	if result.missed == false and result.healed == false:
		for n:SkillActions in auras: 
			await n.on_hit(result)
	if result.damage > 0:
		for n:SkillActions in auras:
			await n.on_damaged(result)
	if result.crit == true:
		for n:SkillActions in auras: 
			await n.on_crit(result)
	if result.revived == true:
		for n:SkillActions in auras:
			await n.on_revived(result)
	if result.healed == true:
		for n:SkillActions in auras:
			await n.on_healed(result)
