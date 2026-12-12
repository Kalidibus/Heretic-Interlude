extends SkillActions

var skill_action_id: StringName = &"fist-s003"


func queue():
	if not skillowner.resources.has(&"crimsoncombo"):
		skillowner.CombatGUI.BattleLog("Combo not ready!")
	elif not skillowner.resources[&"crimsoncombo"] == 2:
		skillowner.CombatGUI.BattleLog("Combo not ready!")
	else: 
		QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	await skillowner.CombatGUI.BattleLog(skillowner.charname + " unleashes the Vermillion Dance!")
	
	await DamageAllEnemies(actionfromqueue, 0)

	await skillowner.BattleLog("The dance ends...")
	skillowner.resources.erase(&"crimsoncombo")
	
	skillowner.CloseTurn()
