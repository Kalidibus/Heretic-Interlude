extends SkillActions
var skill_action_id: StringName = &"illusionist-s001"

func combat_start(passive_owner:Entity, party:Array, enemies:Array):
	skillowner.Combat.auras.append(self)

func on_miss(action: ActionResult):
	if action.defender == skillowner: 
		skillowner.resources[&"DECEIT"] = skillowner.resources.get(&"DECEIT", 0) + 1
		skillowner.BattleLog(skillowner.charname + " accumulates Deceit! Current Deceit is " + str(skillowner.resources.get(&"DECEIT")))
		#if skillowner.auras.has(&"SHAPESINTHEFOG") == true and CheckMiss(attacker) == true:
		#		var damage = Damage(attacker, Stat(stat.INT), damage_type.DEEP)
		#		CombatGUI.BattleLog(charname + " counter-attacks " + attacker.charname + " for " + str(damage) + "!" )
	else: pass #can add a check here to see if passive is enabled to allow countering for whole party.
