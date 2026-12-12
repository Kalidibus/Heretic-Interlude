extends SkillActions
var skill_action_id: StringName = &"cleric-s006"
var THRESHOLD: int = 150

func combat_start(passive_owner:Entity, party:Array, enemies:Array):
	passive_owner.Combat.auras.append(self)
	skillowner = passive_owner
func on_healed(action: ActionResult):
	skillfile = SkillDict.skills_by_id.get(skill_action_id)
	var target = action.target
	var actionowner = action.attacker

	if target.enemy == false and actionowner == skillowner and action.overheal > 0:
		actionowner.BattleLog(actionowner.charname + "'s overheal accumulates Spiritual Force.")
		if actionowner.resources.has(&"SPIRITUALFORCE"):
			actionowner.resources[&"SPIRITUALFORCE"] += action.heal_amount
		else:
			actionowner.resources[&"SPIRITUALFORCE"] = action.heal_amount

	if actionowner.resources.has(&"SPIRITUALFORCE"):
		if actionowner.resources[&"SPIRITUALFORCE"] >= THRESHOLD:
				actionowner.BattleLog("Spiritual Force bursts forth from " + actionowner.charname+"!")
				var actionforqueue = ActionforQueue.new()
				actionforqueue.owner = actionowner
				actionforqueue.action = self
				await DamageAllEnemies(actionforqueue, 0)
				actionowner.resources[&"SPIRITUALFORCE"] -= THRESHOLD
