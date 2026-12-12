extends SkillActions

var skill_action_id: StringName = &"felmage-s007"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	skillowner.CombatGUI.BattleLog(skillowner.charname + " unleashes a Levin Storm!")
	await DamageAllEnemies(actionfromqueue, 0)
	skillowner.CombatGUI.BattleLog("The storm abates...")
	skillowner.CloseTurn()
