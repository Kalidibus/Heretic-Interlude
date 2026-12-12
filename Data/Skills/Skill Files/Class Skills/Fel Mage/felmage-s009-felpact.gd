extends SkillActions

var skill_action_id: StringName = &"felmage-s009"



func queue():
	#requires different logic to spend HP instead of MP
	if skillowner.Stat(Entity.stat.HP) <= mpcost: 
		skillowner.BattleLog(skillowner.charname + " doesn't have enough remaining life for this exchange!")
		return 
	else: 
		QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	actionowner.take_damage(mpcost, Entity.damage_type.TRUE)
	actionowner.MPCost(skillfile)
	actionowner.BattleLog(actionowner.charname + " exchanges blood for power. MP restored!")
	actionowner.CloseTurn()
