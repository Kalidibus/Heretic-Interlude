extends SkillActions

var skill_action_id: StringName = &"felmage-s012"


func combat_start(passive_owner:Entity, party:Array, enemies:Array):
	Combat.auras.append(self)
	skillowner = passive_owner
	print("started")

func on_damaged(action: ActionResult):
	var actionowner = action.attacker
	print("triggered")
	if actionowner == skillowner:
		for n in Entity.damage_type.values():
			var type = &"lastdamagetype"+str(n)
			if n == action.damage_type: #if the same damage type as was used last turn, either set to 1 or add another.
				if actionowner.resources.has(type):
					actionowner.resources[type] += 1
					print("added")
					if actionowner.resources[type] == 3: #check if you've cast the same damage type in a row 3 times, and add a stack of Profane Sequence if so.
						actionowner.resources[type] = 0
						actionowner.BattleLog(actionowner.charname + " has acquired PROFANE SEQUENCE")
						if actionowner.resources.has(&"PROFANESEQUENCE"):
							actionowner.resources[&"PROFANESEQUENCE"] += 1
						else:
							actionowner.resources[&"PROFANESEQUENCE"] = 1
				if not actionowner.resources.has(type):
					actionowner.resources[type] = 1
					print("added")
			else: #if not the same damage type as used last turn, then erase the value entirely.
				actionowner.resources.erase(type)
				print("erased")
