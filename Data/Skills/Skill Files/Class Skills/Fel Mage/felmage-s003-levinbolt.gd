extends SkillActions

var skill_action_id: StringName = &"felmage-s003"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	skillowner.CombatGUI.BattleLog(skillowner.charname + " launches a bolt of thunderous Levin at " + actionfromqueue.target.charname + "!")
	DamageSingleEnemy(actionfromqueue, 0)
	skillowner.CloseTurn()
