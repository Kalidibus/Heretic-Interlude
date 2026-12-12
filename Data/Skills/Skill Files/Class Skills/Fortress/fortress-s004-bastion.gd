extends SkillActions

var skill_action_id: StringName = &"fortress-s004"

func queue():
	QueueSingleAlly(skill_action_id)

func execute(actionfromqueue :ActionforQueue):
	CombatGUI.BattleLog(actionfromqueue.owner.charname + " provides shelter behind her shields to " + actionfromqueue.target.charname + "!")
	HealOneAlly(actionfromqueue, 0)
	actionfromqueue.owner.CloseTurn()
