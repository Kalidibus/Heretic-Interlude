extends SkillActions

var skill_action_id: StringName = &"felmage-s005"


func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	skillowner.CombatGUI.BattleLog(skillowner.charname + " unleashes a Fel Storm!")
	await DamageAllEnemies(actionfromqueue, 0)
	skillowner.CombatGUI.BattleLog("The storm abates...")
	skillowner.CloseTurn()
