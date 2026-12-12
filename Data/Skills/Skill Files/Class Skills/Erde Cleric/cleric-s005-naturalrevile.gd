extends SkillActions

var skill_action_id: StringName = &"cleric-s005"


func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner

	actionowner.CombatGUI.BattleLog(actionowner.charname + " unleashes a swarm of roots!")
	DamageAllEnemies(actionfromqueue, 0)
	actionowner.CombatGUI.BattleLog("The storm abates...")
	actionowner.CloseTurn()
