extends SkillActions

var skill_action_id: StringName = &"dancer-s004"


func queue():
		QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	await skillowner.CombatGUI.BattleLog(skillowner.charname + " performs a whirling dance of blades!")
	
	var damage : int = 0
	for stat in skillfile.stat_scaling:
		damage += skillowner.Stat(stat)
	if damage == 0: print("no stat scaling!")
	
	await DamageOneRow(actionfromqueue, damage, Entity.row_line.FRONT)

	await skillowner.BattleLog("The dance ends...")
	
	skillowner.CloseTurn()
