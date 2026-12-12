extends SkillActions
var skill_action_id: StringName = &"cleric-s001"


func queue():
	QueueSingleAlly(skill_action_id)

func execute(actionfromqueue :ActionforQueue):
	HealOneAlly(actionfromqueue, 0)
	skillowner.CloseTurn()
