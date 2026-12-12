extends SkillActions

var skill_action_id: StringName = &"cleric-s003"

func queue():
	QueueSingleEnemy(skill_action_id)
func execute(actionfromqueue :ActionforQueue):
	DamageSingleEnemy(actionfromqueue, 0)
	skillowner.CloseTurn()
