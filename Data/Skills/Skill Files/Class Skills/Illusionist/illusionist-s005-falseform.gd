extends SkillActions

var skill_action_id: StringName = &"illusionist-s005"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	var amount = (1.5 + (skill_level * scaling)) * MODIFIER

	skillowner.StatMod(Entity.stat.EVD, amount, 4)
	skillowner.resources[&"MISTBORNE"] = 4
	
	skillowner.CombatGUI.BattleLog(skillowner.charname + " enters the Mistborne state! Evasion increased!")
	skillowner.CloseTurn()
