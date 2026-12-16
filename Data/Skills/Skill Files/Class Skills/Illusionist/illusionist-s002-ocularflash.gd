extends SkillActions

var skill_action_id: StringName = &"illusionist-s002"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	var target: Entity = actionfromqueue.target
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	var amount = (25 + (skill_level * scaling)) * MODIFIER
	
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " attempts to blind " + target.charname)
	target.AttemptStatusAilment(Entity.status_effects.BLIND, 0, 3, amount)
	
	actionowner.CloseTurn()
