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
	
	var damage = (skillowner.Stat(Entity.stat.STR) + skillowner.Stat(Entity.stat.SPD))
	
	await DamageAllEnemies(actionfromqueue, damage)

	await skillowner.BattleLog("The dance ends...")
	skillowner.resources.erase(&"crimsoncombo")
	
	skillowner.CloseTurn()
