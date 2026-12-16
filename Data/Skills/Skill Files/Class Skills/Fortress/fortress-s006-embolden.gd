extends SkillActions

var skill_action_id: StringName = &"fortress-s006"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner

	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	var amount = int((1.25 + (skill_level * scaling)/10) * MODIFIER)
	
	actionowner.MPCost(skillfile)
	actionowner.StatMod(Entity.stat.DEF, amount, 2)
	CombatGUI.BattleLog(actionowner.charname + " takes on a defensive stances! DEF Increased.")
	actionowner.CloseTurn()
