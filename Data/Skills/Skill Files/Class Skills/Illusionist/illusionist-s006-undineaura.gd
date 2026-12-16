extends SkillActions

var skill_action_id: StringName = &"illusionist-s003"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	var amount = (0.4  + (skill_level * scaling)) * MODIFIER
	
	for target:Entity in actionowner.get_enemy_targets():
		target.StatMod(Entity.stat.CRIT, amount, 3)

	if actionowner.resources.has(&"MISTBORNE"):
		for target:Entity in actionowner.get_enemy_targets():
			target.StatMod(Entity.stat.CRIT, amount, 3)
			target.StatMod(Entity.stat.ACC, amount, 3)
		actionowner.CombatGUI.BattleLog(actionowner.charname + " exudes an Undine Aura. Enemy Crit and Accuracy decreased!")
	else: 
		for target:Entity in actionowner.get_enemy_targets():
			target.StatMod(Entity.stat.CRIT, amount, 3)
		actionowner.CombatGUI.BattleLog(actionowner.charname + " exudes an Undine Aura. Enemy Crit decreased!")
	
	actionowner.CloseTurn()
