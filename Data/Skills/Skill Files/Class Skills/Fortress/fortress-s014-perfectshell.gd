extends SkillActions

var skill_action_id: StringName = &"fortress-s014"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	actionowner.StatMod(Entity.stat.DEF, 999, 1)
	actionowner.StatMod(Entity.stat.RES, 999, 1)
	actionowner.MPCost(skillfile) 
	
	CombatGUI.BattleLog(actionowner.charname + " uses Perfect Shell!")
	
	#passes to the DEFEND action to close the turn.
	SkillDict.skill_actions_by_id.get(&"DEFEND").execute(actionfromqueue)
