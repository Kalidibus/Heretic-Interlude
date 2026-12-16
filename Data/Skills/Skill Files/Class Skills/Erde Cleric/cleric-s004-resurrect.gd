extends SkillActions
var skill_action_id: StringName = &"cleric-s004"

func queue():
	QueueSingleAlly(skill_action_id)

func execute(actionfromqueue :ActionforQueue):
	var file: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	var target = file.target
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	var amount: int = int((actionfromqueue.owner.Stat(Entity.stat.FTH) + (skill_level * skillfile.skill_level_scaling)) * MODIFIER)

	
	if target.stats[Entity.stat.HP] != 0:
		actionfromqueue.owner.BattleLog(target.charname + " is not dead!")
		actionfromqueue.owner.CloseTurn()
	else:
		actionfromqueue.target.get_healed(amount)
		CombatGUI.BattleLog(actionfromqueue.owner.charname + " blesses " + actionfromqueue.target.charname + " with the bounty of the forest, healing her for " + str(amount) + " HP!")
		actionfromqueue.owner.MPCost(skillfile)
	actionfromqueue.owner.CloseTurn()
