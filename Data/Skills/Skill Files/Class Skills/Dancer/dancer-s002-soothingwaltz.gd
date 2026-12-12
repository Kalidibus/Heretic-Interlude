extends SkillActions

var skill_action_id: StringName = &"dancer-s002"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	
	for n in skillowner.get_party_targets():
		
		if n.stats[Entity.stat.HP] != 0: n.AttemptStatusAilment(Entity.status_effects.REGEN, 30 * MODIFIER, 3, 0)

	skillowner.BattleLog(skillowner.charname + "'s Soothing Waltz begins healing the party!")
	skillowner.CloseTurn()
