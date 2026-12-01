extends SkillActions

var skill_action_id: StringName = &"illusionist-s005"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	skillowner.StatMod(Entity.stat.EVD, 1.5 * MODIFIER, 4)
	skillowner.resources[&"MISTBORNE"] = 4
	
	skillowner.CombatGUI.BattleLog(skillowner.charname + " enters the Mistborne state! Evasion increased!")
	skillowner.CloseTurn()
