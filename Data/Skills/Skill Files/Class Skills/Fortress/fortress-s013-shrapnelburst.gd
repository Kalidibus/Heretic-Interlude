extends SkillActions

var skill_action_id: StringName = &"fortress-s013"

func queue():
	if not skillowner.resources.has(&"IRE") or skillowner.resources[&"IRE"] < 2:
		CombatGUI.BattleLog("Not enough IRE to perform this action!")
		return
	else: QueueNoTarget(skill_action_id)

func execute(actionfromqueue :ActionforQueue):
	var actionowner = actionfromqueue.owner
	
	CombatGUI.BattleLog(actionowner.charname + " unleashes a burst of Shrapnel to the enemy front line!")
	
	DamageOneRow(actionfromqueue, 0, Entity.row_line.FRONT)
	
	actionowner.CloseTurn()
