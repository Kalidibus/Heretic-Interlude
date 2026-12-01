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
	
	var predamage : int = 0
	for stat in skillfile.stat_scaling:
		predamage += skillowner.Stat(stat)
	if predamage == 0: print("no stat scaling!")
	
	var damage = predamage * actionowner.resources[&"DECEIT"] * MODIFIER

	DamageSingleEnemy(actionfromqueue, damage)

	actionowner.CloseTurn()
