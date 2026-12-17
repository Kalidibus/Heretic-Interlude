extends SkillActions
var skill_action_id: StringName = &"fundament-s01"

func queue():
	CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue):
	var target = actionfromqueue.target
	var actionowner :Entity = actionfromqueue.owner
	
	actionowner.BattleLog("The " + actionowner.charname + " sears the party with blinding light!")
	
	for n in target.get_party_targets():
		var result = await actionowner.Damage(n, actionowner.Stat(Entity.stat.INT), Entity.damage_type.VIRTUOS)
		if not result.missed:
			actionowner.BattleLog(target.charname + " is hit for " + str(result.damage) + " damage!")
		await actionowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout

	actionowner.CloseTurn()
