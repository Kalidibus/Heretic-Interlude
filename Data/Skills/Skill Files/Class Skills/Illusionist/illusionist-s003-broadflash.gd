extends SkillActions

var skill_action_id: StringName = &"illusionist-s003"

func queue():
	QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	var amount = (10 + (skill_level * scaling)) * MODIFIER
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " attempts to blind the enemy party!")
	
	for target in actionowner.get_enemy_targets():
		target.AttemptStatusAilment(Entity.status_effects.BLIND, 0, 3, amount)
	
	actionowner.CloseTurn()
