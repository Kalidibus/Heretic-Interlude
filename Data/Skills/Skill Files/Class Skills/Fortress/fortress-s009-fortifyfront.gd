extends SkillActions

var skill_action_id: StringName = &"fortress-s009"

func queue():
	QueueNoTarget(skill_action_id)

func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	actionowner.MPCost(skillfile)

	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	var amount = int((1.5 + (skill_level * scaling)/10) * MODIFIER)
	
	
	var p = actionowner.get_party_targets()
	for n in p:
		if n.row == Entity.row_line.FRONT: n.StatMod(Entity.stat.DEF, amount, 1)
	
	CombatGUI.BattleLog(actionowner.charname + " guards the front row!")
	actionowner.CloseTurn()
	
