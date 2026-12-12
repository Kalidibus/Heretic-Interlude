extends SkillActions

var skill_action_id: StringName = &"fortress-s011"

func queue():
	if not skillowner.resources.has(&"IRE") or skillowner.resources[&"IRE"] < 1:
		CombatGUI.BattleLog("Not enough IRE to perform this action!")
		return
	else: QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner = actionfromqueue.owner
	var target = actionfromqueue.target
	
	CombatGUI.BattleLog(actionowner.charname + " uses Ire to perform a crushing overhead blow to " + target.charname + "!")
	DamageSingleEnemy(actionfromqueue, 0)

	if skillowner.resources[&"IRE"] == 1: 
		skillowner.resources.erase(&"IRE")
	else:
		skillowner.resources[&"IRE"] -= 1

	target.AttemptStatusAilment(Entity.status_effects.STUN, 0, 0, 20)
	actionowner.CloseTurn()
