extends SkillActions

var skill_action_id: StringName = &"felmage-s001"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	skillowner.CombatGUI.BattleLog(skillowner.charname + " launches an eldritch bolt of ink black Fel at " + actionfromqueue.target.charname + "!")
	DamageSingleEnemy(actionfromqueue, 0)
	skillowner.CloseTurn()
