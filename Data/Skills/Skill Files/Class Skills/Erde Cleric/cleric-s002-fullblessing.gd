extends SkillActions
var skill_action_id: StringName = &"cleric-s002"


func queue():
	QueueNoTarget(skill_action_id)

func execute(actionfromqueue :ActionforQueue):
	HealAllAllies(actionfromqueue, 0)
	actionfromqueue.owner.CloseTurn()
