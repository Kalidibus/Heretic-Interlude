extends SkillActions

var skill_action_id: StringName = &"illusionist-s002"

func queue():
	if not skillowner.resources.has(&"DECEIT"):
		skillowner.BattleLog("No DECEIT")
	else:
		QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var target: Entity = actionfromqueue.target
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	var damage = 0 
	
	for n in skillfile.stat_scaling:
			damage += actionowner.Stat(n)
	damage = int((damage +(skill_level * scaling)) * actionowner.resources[&"DECEIT"] * MODIFIER)

	DamageSingleEnemy(actionfromqueue, damage)

	actionowner.CloseTurn()
