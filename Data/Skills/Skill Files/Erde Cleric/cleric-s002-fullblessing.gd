extends SkillActions
var skill_action_id: StringName = &"cleric-s002"

var mpcost:int = 0

func queue():
	var skillfile: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	mpcost = skillfile.skill_mp_cost #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue :ActionforQueue):
	var file: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	
	var amount: int = int(actionfromqueue.owner.Stat(Entity.stat.FTH) * file.skill_general_modifier)
	
	for n in actionfromqueue.owner.get_party_targets():
		if n.stats[Entity.stat.HP] != 0:
			n.get_healed(amount)

	actionfromqueue.owner.BattleLog(actionfromqueue.owner.charname + " Restores the parties health for " + str(amount) + "!")
	actionfromqueue.owner.CloseTurn()
