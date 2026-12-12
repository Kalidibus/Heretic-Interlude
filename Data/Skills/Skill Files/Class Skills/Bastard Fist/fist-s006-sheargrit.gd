extends SkillActions

var skill_action_id: StringName = &"fist-s006"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	actionfromqueue.target = actionowner

	HealOneAlly(actionfromqueue, 0)
	
	actionowner.BattleLog(actionowner.charname + " grits her teeth through the pain. HP recovered!")
	
	actionowner.CloseTurn()
