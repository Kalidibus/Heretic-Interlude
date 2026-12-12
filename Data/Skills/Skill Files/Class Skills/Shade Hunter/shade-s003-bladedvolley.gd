extends SkillActions

var skill_action_id: StringName = &"shade-s003"


func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner

	actionowner.CombatGUI.BattleLog(actionowner.charname + " fires a Bladed Volley!")
	DamageOneRow(actionfromqueue, 0, Entity.row_line.BACK)
	actionowner.CombatGUI.BattleLog("The volley concludes...")
	actionowner.CloseTurn()
