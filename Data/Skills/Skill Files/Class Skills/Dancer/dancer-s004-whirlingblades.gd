extends SkillActions

var skill_action_id: StringName = &"dancer-s004"


func queue():
		QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	await skillowner.CombatGUI.BattleLog(skillowner.charname + " performs a whirling dance of blades!")
	
	await DamageOneRow(actionfromqueue, 0, Entity.row_line.FRONT)

	await skillowner.BattleLog("The dance ends...")
	
	skillowner.CloseTurn()
