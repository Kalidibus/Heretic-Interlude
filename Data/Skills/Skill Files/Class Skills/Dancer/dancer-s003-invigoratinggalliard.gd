extends SkillActions

var skill_action_id: StringName = &"dancer-s003"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	for n in skillowner.get_party_targets():
		if n.stats[Entity.stat.HP] != 0: n.StatMod(Entity.stat.SPD, 1.25 * MODIFIER, 2)
	
	skillowner.BattleLog(skillowner.charname + "'s Raptor Samba emboldens the party. Strength increased!")
	skillowner.CloseTurn()
