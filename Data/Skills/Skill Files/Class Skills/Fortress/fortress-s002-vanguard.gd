extends SkillActions

var skill_action_id: StringName = &"fortress-s002"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	DamageSingleEnemy(actionfromqueue, 0)
	skillowner.CloseTurn()
