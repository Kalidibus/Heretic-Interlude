extends SkillActions

var skill_action_id: StringName = &"shade-s001"


func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var target = actionfromqueue.target
	var actionowner = actionfromqueue.owner
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " fires a poison drenched arrow at " + target.charname +"!")
	DamageSingleEnemy(actionfromqueue, 0)
	
	target.AttemptStatusAilment(Entity.status_effects.POISON, actionowner.Stat(Entity.stat.DEX) * 0.8, 3, 20)
	actionowner.CloseTurn()
