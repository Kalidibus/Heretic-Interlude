extends SkillActions
var skill_action_id: StringName = &"misalign-s01"

func queue():
	CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue):
	var actionowner = actionfromqueue.owner
	
	var total_leech:int = 0
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " realigns the battlefield!")

	#leeches health from party
	for n in actionowner.get_party_targets():
		if await actionowner.CheckMiss(n): 
			await actionowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout
		else: 
			var damage_dealt = await actionowner.Damage(n, 0.8 * actionowner.Stat(Entity.stat.FTH), Entity.damage_type.FEL)
			await actionowner.CombatGUI.BattleLog(actionowner.charname + " leeches " + str(damage_dealt.damage) + " health from " + n.charname + "!")
			total_leech += int(damage_dealt.damage)
			await actionowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout

	#calculates the total amount leeched, and how much to give back to enemies
	var enemy_array = actionowner.get_enemy_targets()
	var amount_healed: int = int(total_leech / float(enemy_array.size()))

	#gives it back to enemies
	for e in enemy_array:
		e.get_healed(amount_healed)
		await actionowner.BattleLog(actionowner.charname + " transfers " + str(amount_healed) + " health to " + e.charname + "!")
		await actionowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout
	actionowner.CloseTurn()
