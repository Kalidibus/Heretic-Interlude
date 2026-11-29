extends SkillActions
var skill_action_id: StringName = &"cleric-s001"

var mpcost:int = 0

func queue():
	var skillfile: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	mpcost = skillfile.skill_mp_cost #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.AllyTargetList(self)

func execute(actionfromqueue :ActionforQueue):
	var file: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	var target = file.target
	var amount: int = int(actionfromqueue.owner.Stat(Entity.stat.FTH) * 4 * file.skill_general_modifier)
	
	if target.stats[Entity.stat.HP] != 0:
		actionfromqueue.owner.BattleLog(target.charname + " is not dead!")
		actionfromqueue.owner.CloseTurn()
	else:
		actionfromqueue.target.get_healed(amount)
		CombatGUI.BattleLog(actionfromqueue.owner.charname + " blesses " + actionfromqueue.target.charname + " with the bounty of the forest, healing her for " + str(amount) + " HP!")
		actionfromqueue.owner.MPCost(10)
	actionfromqueue.owner.CloseTurn()
