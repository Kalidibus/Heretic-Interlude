extends SkillActions

var skill_action_id: StringName = &"fortress-s012"

func queue():
	if not skillowner.resources.has(&"IRE") or skillowner.resources[&"IRE"] < 3:
		CombatGUI.BattleLog("Not enough IRE to perform this action!")
		return
	else: QueueNoTarget(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	
	CombatGUI.BattleLog(actionowner.charname + " unleashes Debilatio!")
	
	DamageAllEnemies(actionfromqueue, 0)

	if skillowner.resources[&"IRE"] == 3: 
		skillowner.resources.erase(&"IRE")
	else:
		skillowner.resources[&"IRE"] -= 3

	actionowner.CloseTurn()
