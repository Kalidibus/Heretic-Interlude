extends SkillActions

var skill_action_id: StringName = &"shade-s004"


func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var target :Entity = actionfromqueue.target

	DamageSingleEnemy(actionfromqueue, 0)
	
	if Globals.RNG() >= 50: 
		target.StatMod(Entity.stat.DEF, 0.6, 2)
		actionowner.CombatGUI.BattleLog(target.charname + "'s Defense is weakened!")
	
	actionowner.CloseTurn()
