extends SkillActions

var skill_action_id: StringName = &"fist-s002"



func queue():
	if not skillowner.resources.has(&"crimsoncombo"):
		skillowner.CombatGUI.BattleLog("Combo not ready!")
	elif not skillowner.resources[&"crimsoncombo"] == 1:
		skillowner.CombatGUI.BattleLog("Combo not ready!")
	else: QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	await DamageSingleEnemy(actionfromqueue, 9)
	
	skillowner.resources[&"crimsoncombo"] = 2
	
	skillowner.CloseTurn()
	
