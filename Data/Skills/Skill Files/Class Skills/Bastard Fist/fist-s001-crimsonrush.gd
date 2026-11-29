extends SkillActions

var skill_action_id: StringName = &"fist-s001"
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
	
	actionowner.MPCost(mpcost)
	
	for number in range(3):
		var adjusteddamage = await actionowner.Damage(target, (actionowner.Stat((Entity.stat.STR) + actionowner.Stat(Entity.stat.STR)) * MODIFIER), Entity.damage_type.IMPACT)
		if not adjusteddamage.missed: CombatGUI.BattleLog(actionowner.charname + " has attacked " + target.charname + " for " + str(adjusteddamage.damage) + " damage!")
		await actionowner.get_tree().create_timer(0.5).timeout
	actionowner.resources[&"crimsoncombo"] = 1
	
	actionowner.CloseTurn()
