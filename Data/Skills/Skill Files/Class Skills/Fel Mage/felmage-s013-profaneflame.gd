extends SkillActions

var skill_action_id: StringName = &"felmage-s013"

func queue():
	if not skillowner.resources.has(&"PROFANESEQUENCE") or skillowner.resources[&"PROFANESEQUENCE"] < 1:
		CombatGUI.BattleLog("Not enough PROFANE SEQUENCE to perform this action!")
		return
	else: 
		QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner = actionfromqueue.owner
	var target = actionfromqueue.target
	
	actionowner.BattleLog(actionowner.charname + " completes a Profane Ritual! Casts a " + skillfile.skill_name + " against " + target.charname + "!")
	DamageSingleEnemy(actionfromqueue, 0)
	if skillowner.resources.has(&"PROFANESEQUENCE"):
		skillowner.resources[&"PROFANESEQUENCE"] -= 1
	actionowner.CloseTurn()
	
