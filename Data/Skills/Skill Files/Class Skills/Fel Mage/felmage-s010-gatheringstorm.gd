extends SkillActions

var skill_action_id: StringName = &"felmage-s010"

var round_count = 0
var one_strike_per_round:Array[Entity] = []

func queue():
	skillfile = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	mpcost = skillfile.skill_mp_cost #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	#var target :Entity = actionfromqueue.target
	
	actionowner.MPCost(skillfile)
	actionowner.Combat.auras.append(self)
	
	actionowner.CombatGUI.BattleLog(actionowner.charname + " calls forth a monstrous thunderhead. It roils above, lashing out with bursts")
	round_count = 3
	actionowner.CloseTurn()

#count down each round then remove.
func on_beginning_of_round():
	round_count -= 1
	if round_count == 0: 
		skillowner.CombatGUI.BattleLog("The thundercloud from " + skillowner.charname + " dissapates...")
		skillowner.Combat.auras.erase(self)

#check damage type and allegiance, and throw a thunderbolt if everything matches. It's almost working, it just strikes before the damage does currently.
func on_damaged(action: ActionResult):
	var actionowner :Entity = action.attacker
	var target :Entity = action.defender
	
	if actionowner != skillowner: return
	
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	var damage = 0 
	
	for n in skillfile.stat_scaling:
		damage += actionowner.Stat(n)
	damage = int((damage +(skill_level * scaling)) * MODIFIER)
	
	#update this later on if you want this ability to be used by enemies. 
	if not target.enemy: 
		return
	elif one_strike_per_round.has(target):
		return
	elif action.damage_type == Entity.damage_type.INFERNAL or action.damage_type == Entity.damage_type.LEVIN:

		one_strike_per_round.append(target)
		var adjusteddamage = await skillowner.Damage(target, damage, Entity.damage_type.LEVIN)
		actionowner.CombatGUI.BattleLog("A bolt from the thunderhead hits "+target.charname + " for " + str(adjusteddamage.damage) + " damage!")
		await actionowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout

func on_turn_end(actionfromqueue: ActionforQueue):
	one_strike_per_round = []
