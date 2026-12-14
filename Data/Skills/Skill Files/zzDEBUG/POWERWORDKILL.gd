extends SkillActions

var skill_action_id: StringName = &"POWERWORDKILL"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner = actionfromqueue.owner
	
	DamageSingleEnemy(actionfromqueue, 0)
	actionowner.CloseTurn()
