extends SkillActions

var skill_action_id: StringName = &"shade-s004"
var mpcost:int = 0


func queue():
	var skillfile: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	mpcost = skillfile.skill_mp_cost #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.TargetList(self)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var target :Entity = actionfromqueue.target

	var adjusteddamage = await actionowner.Damage(target, (actionowner.Stat(Entity.stat.SPD) * MODIFIER), Entity.damage_type.PIERCE)
	
	actionowner.MPCost(mpcost)
	
	target.AttemptStatusAilment(Entity.status_effects.POISON, actionowner.Stat(Entity.stat.DEX) * 0.8, 3, 20)
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " fires a poison drenched arrow at " + target.charname + ", hitting it for " + str(adjusteddamage.damage) + " damage!")
	
	if Globals.RNG() >= 50: 
		target.StatMod(Entity.stat.DEF, 0.6, 2)
		actionowner.CombatGUI.BattleLog(target.charname + "'s Defense is weakened!")
	actionowner.CloseTurn()
