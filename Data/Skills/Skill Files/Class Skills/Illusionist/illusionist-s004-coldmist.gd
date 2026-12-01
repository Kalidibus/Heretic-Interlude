extends SkillActions

var skill_action_id: StringName = &"illusionist-s004"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	for n : Entity in skillowner.get_party_targets():
		if n.stats[Entity.stat.HP] != 0: n.StatMod(Entity.stat.EVD, 1.6 * MODIFIER, 1)
	
	skillowner.CombatGUI.BattleLog(skillowner.charname + "'s Cold Mist billows across the battlefield. Party Evasion increased!")
	skillowner.CloseTurn()
