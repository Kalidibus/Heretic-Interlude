extends SkillActions

var skill_action_id: StringName = &"fist-s004"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	actionowner.MPCost(skillfile.skill_mp_cost)
	actionowner.StatMod(Entity.stat.STR, 1.25, 2)
	actionowner.BattleLog(actionowner.charname + " draws upon her Bastard Spirit. STR Increased.")
	
	actionowner.CloseTurn()
