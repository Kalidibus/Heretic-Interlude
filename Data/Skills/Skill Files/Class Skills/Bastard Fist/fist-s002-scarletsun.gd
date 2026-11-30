extends SkillActions

var skill_action_id: StringName = &"fist-s002"



func queue():
	if not skillowner.resources.has(&"crimsoncombo"):
		skillowner.CombatGUI.BattleLog("Combo not ready!")
	elif not skillowner.resources[&"crimsoncombo"] == 1:
		skillowner.CombatGUI.BattleLog("Combo not ready!")
	else: QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var damage = actionfromqueue.owner.Stat(Entity.stat.STR) + actionfromqueue.owner.Stat(Entity.stat.SPD)
	
	await DamageSingleEnemy(actionfromqueue, damage)
	
	skillowner.resources[&"crimsoncombo"] = 2
	
	skillowner.CloseTurn()
	
