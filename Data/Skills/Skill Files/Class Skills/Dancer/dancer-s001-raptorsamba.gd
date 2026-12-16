extends SkillActions

var skill_action_id: StringName = &"dancer-s001"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	var amount = (1.25 + (skill_level * scaling)) * MODIFIER
	
	for n in skillowner.get_party_targets():
		if n.stats[Entity.stat.HP] != 0:
			n.StatMod(Entity.stat.STR, amount, 2)
	
	skillowner.BattleLog(skillowner.charname + "'s Raptor Samba emboldens the party. Strength increased!")
	skillowner.CloseTurn()
