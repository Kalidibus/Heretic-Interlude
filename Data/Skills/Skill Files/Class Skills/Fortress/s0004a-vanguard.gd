extends SkillActions

var skill_action_id: StringName = &"s0004a"

func queue():
	QueueSingleEnemy(&"s0004")
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	var damage = actionowner.stats[Entity.stat.DEF] * actionowner.statmods[Entity.stat.DEF] * MODIFIER
	var adjusteddamage = actionfromqueue.target.take_damage(damage, Entity.damage_type.IMPACT)
	actionowner.MPCost(mpcost)
	CombatGUI.BattleLog(actionowner.charname + " has attacked " + actionfromqueue.target.charname + " for " + str(adjusteddamage) + " damage!")
	actionowner.CloseTurn()
