extends SkillActions

var skill_action_id: StringName = &"fist-s005"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	actionowner.MPCost(skillfile.skill_mp_cost)

	actionowner.StatMod(Entity.stat.STR, 1.5, 2)
	actionowner.StatMod(Entity.stat.SPD, 1.5, 2)
	actionowner.StatMod(Entity.stat.DEF, 0.6, 2)
	
	actionowner.BattleLog(actionowner.charname + " draws upon her Lunatic Spirit. STR and SPD Increased! DEF Decreased.")
	
	actionowner.CloseTurn()
