extends SkillActions

var skill_action_id: StringName = &"fist-s005"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	var amount_to_modify = (1.5  + (PlayerData.GetSkillLevel(skillowner, skillfile.skill_id) * skillfile.skill_level_scaling)) * MODIFIER

	actionowner.StatMod(Entity.stat.STR, amount_to_modify, 2)
	actionowner.StatMod(Entity.stat.SPD, amount_to_modify, 2)
	actionowner.StatMod(Entity.stat.DEF, 0.6, 2)
	
	actionowner.BattleLog(actionowner.charname + " draws upon her Lunatic Spirit. STR and SPD Increased! DEF Decreased.")
	actionowner.MPCost(skillfile)
	actionowner.CloseTurn()
