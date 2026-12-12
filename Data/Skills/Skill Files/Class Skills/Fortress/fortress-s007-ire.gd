extends SkillActions

var skill_action_id: StringName = &"fortress-s007"


func combat_start(passive_owner:Entity, party:Array, enemies:Array):
	skillfile = SkillDict.skills_by_id.get(skill_action_id)
	Combat.auras.append(self)
	skillowner = passive_owner

func on_hit(action:ActionResult):
	if action.target == skillowner:
		if skillowner.current_state == Entity.state.DEFENDING:
			skillowner.resources[&"IRE"] = skillowner.resources.get(&"IRE", 0) + 1 #checks IRE and increments by 1
			skillowner.CombatGUI.BattleLog(skillowner.charname + "'s Ire rises... Current Ire is " + str(skillowner.resources[&"IRE"]))
