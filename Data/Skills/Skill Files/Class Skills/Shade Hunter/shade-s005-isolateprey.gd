extends SkillActions

var skill_action_id: StringName = &"shade-s005"


func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var target :Entity = actionfromqueue.target
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling

	#override normal damage calculation. Base it on number of status ailments
	var precalc_damage = max((actionowner.Stat(Entity.stat.SPD)*0.5), (actionowner.Stat(Entity.stat.SPD) * target.status.size()))
	var damage = (precalc_damage + (skill_level * scaling)) * MODIFIER
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " strikes at the vitals of the weakened " + target.charname + "!")
	
	DamageSingleEnemy(actionfromqueue, damage)
	
	actionowner.CloseTurn()
