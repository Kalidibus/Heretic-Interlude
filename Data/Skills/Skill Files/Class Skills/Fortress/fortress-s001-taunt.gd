extends SkillActions

var skill_action_id: StringName = &"fortress-s001"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	#add MARKED status effect
	var previousvalue = actionowner.statres[actionowner.status_effects.MARKED] #preserve previous value to ensure that the marked affect goes in at 100% chance successrate.
	actionowner.statres[actionowner.status_effects.MARKED] = 0
	if not actionowner.status.has(actionowner.status_effects.MARKED):
		actionowner.AttemptStatusAilment(actionowner.status_effects.MARKED, 80, 2, 0)
	actionowner.statres[actionowner.status_effects.MARKED] = previousvalue
	
	#increase base aggro
	actionowner.HATE += (int(25 * MODIFIER * (skill_level * scaling)))

	#consume MP, post battlelog text, and close turn
	actionowner.MPCost(skillfile) 
	CombatGUI.BattleLog(actionowner.charname + " Taunts the enemy!")
	actionowner.CloseTurn()
