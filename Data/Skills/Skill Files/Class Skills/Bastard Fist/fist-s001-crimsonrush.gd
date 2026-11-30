extends SkillActions

var skill_action_id: StringName = &"fist-s001"



func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var damage = actionfromqueue.owner.Stat(Entity.stat.STR) + actionfromqueue.owner.Stat(Entity.stat.SPD)
	
	for number in range(3):
		await DamageSingleEnemy(actionfromqueue, damage)
		await skillowner.get_tree().create_timer(0.5).timeout
	
	skillowner.resources[&"crimsoncombo"] = 1
	
	skillowner.CloseTurn()
