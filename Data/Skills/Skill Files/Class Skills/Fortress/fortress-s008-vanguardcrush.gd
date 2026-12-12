extends SkillActions

var skill_action_id: StringName = &"fortress-s008"

func queue():
	if not skillowner.resources.has(&"IRE") or skillowner.resources[&"IRE"] < 1:
		CombatGUI.BattleLog("Not enough IRE to perform this action!")
		return
	else: 
		QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner = actionfromqueue.owner
	var target = actionfromqueue.target
	
	actionowner.BattleLog(actionowner.charname + " unleashes her IRE! Performs a " + skillfile.skill_name + " against " + target.charname + "!")
	DamageSingleEnemy(actionfromqueue, 0)
	if skillowner.resources.has(&"IRE"):
		skillowner.resources[&"IRE"] -= 1
	actionowner.CloseTurn()
	
