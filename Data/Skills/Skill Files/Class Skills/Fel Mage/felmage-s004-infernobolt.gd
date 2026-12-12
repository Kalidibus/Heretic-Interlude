extends SkillActions

var skill_action_id: StringName = &"felmage-s004"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	skillowner.CombatGUI.BattleLog(skillowner.charname + " launches a bolt of molten Inferno at " + actionfromqueue.target.charname + "!")
	DamageSingleEnemy(actionfromqueue, 0)
	skillowner.CloseTurn()
