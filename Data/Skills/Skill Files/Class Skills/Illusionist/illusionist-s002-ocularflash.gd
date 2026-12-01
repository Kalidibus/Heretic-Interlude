extends SkillActions

var skill_action_id: StringName = &"illusionist-s002"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var target: Entity = actionfromqueue.target
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " attempts to blind " + target.charname)
	target.AttemptStatusAilment(Entity.status_effects.BLIND, 0, 3, 25 * MODIFIER)
	
	actionowner.CloseTurn()
