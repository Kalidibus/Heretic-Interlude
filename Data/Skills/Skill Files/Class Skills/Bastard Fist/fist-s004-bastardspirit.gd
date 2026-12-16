extends SkillActions

var skill_action_id: StringName = &"fist-s004"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	var amount_to_modify = (1.25  + (PlayerData.GetSkillLevel(skillowner, skillfile.skill_id) * skillfile.skill_level_scaling)) * MODIFIER
	
	actionowner.MPCost(skillfile)
	actionowner.StatMod(Entity.stat.STR, amount_to_modify, 2)
	actionowner.BattleLog(actionowner.charname + " draws upon her Bastard Spirit. STR Increased.")
	
	actionowner.CloseTurn()
