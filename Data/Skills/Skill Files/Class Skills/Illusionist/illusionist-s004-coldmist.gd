extends SkillActions

var skill_action_id: StringName = &"illusionist-s004"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	var amount = (1.6 + (skill_level * scaling)) * MODIFIER
	
	for n : Entity in skillowner.get_party_targets():
		if n.stats[Entity.stat.HP] != 0: n.StatMod(Entity.stat.EVD, amount, 1)
	
	skillowner.CombatGUI.BattleLog(skillowner.charname + "'s Cold Mist billows across the battlefield. Party Evasion increased!")
	skillowner.CloseTurn()
