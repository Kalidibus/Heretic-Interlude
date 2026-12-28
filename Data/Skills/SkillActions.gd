class_name SkillActions
extends Node

var skillowner: Entity
@onready var CombatGUI: CGUI 
@onready var Combat: Node
var MODIFIER: float = 1 #use this as a general modifier value for tweaking damage

var defending: bool = false
var firststrike: bool = false

var skillfile: SkillClass
var mpcost:int = 0

#Scripts that are to be called during phases of routine combat
func combat_start(passive_owner:Entity, party:Array, enemies:Array):
	pass
func on_beginning_of_round():
	pass
func on_turn_start(actionfromqueue: ActionforQueue):
	pass
func on_turn_end(actionfromqueue: ActionforQueue):
	pass
func execute(actionfromqueue):
	pass
func on_end_of_round(owner: Node, target: Node):
	pass


#Scripts that are to be called during conditionals in combat
func on_skill_used(owner: Node, target: Node):
	pass
func on_item_used(owner: Node, target: Node):
	pass
func on_hit(action:ActionResult):
	pass
func on_crit(action:ActionResult):
	pass
func on_damaged(action: ActionResult):
	pass
func on_miss(action: ActionResult):
	pass
func on_healed(action: ActionResult):
	pass
func on_revived(action: ActionResult):
	pass

#Unique Scripts - Always check if there's a way to incorporate the skill into a standard effect above rather than creating new checks every time anything happens.
#For example: "On crit" should be a subcheck on "on_hit" instead of a whole new thing. 


#General Actions
#Checks MPcost from file and queues attack on single enemy
func QueueNoTarget(skill_action_id: StringName):
	skillfile = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	mpcost = skillfile.skill_mp_cost  + (skillfile.skill_mp_level_scaling * skill_level) #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.QueueAction(skillowner, self)

func QueueSingleEnemy(skill_action_id: StringName):
	skillfile = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	mpcost = skillfile.skill_mp_cost  + (skillfile.skill_mp_level_scaling * skill_level) #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.StartTargetingEnemy(self)

func QueueSingleAlly(skill_action_id: StringName):
	skillfile = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	var skill_level = PlayerData.GetSkillLevel(skillowner, skillfile.skill_id)
	mpcost = skillfile.skill_mp_cost  + (skillfile.skill_mp_level_scaling * skill_level) #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.StartTargetingAlly(self)

func DamageSingleEnemy(actionfromqueue:ActionforQueue, damage :int) -> ActionResult:
	var actionowner :Entity = actionfromqueue.owner
	var target :Entity = actionfromqueue.target
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	#skip everything if enemy is already dead
	if target.stats[Entity.stat.HP] ==0: return ActionResult.new()
	
	#apply scaling from mods and then also the skills level and modifiers. 
	#If a damage value is passsed, then override this calculation.
	if damage == 0:
		for n in skillfile.stat_scaling:
			damage += actionowner.Stat(n)
		damage = int((damage +(skill_level * scaling)) * MODIFIER)
	
	var adjusteddamage : ActionResult = await actionowner.Damage(target, damage, skillfile.skill_damage_type)
	
	actionowner.MPCost(skillfile)
	
	if not adjusteddamage.missed: 
		actionowner.CombatGUI.BattleLog(actionowner.charname + " hits " + target.charname + " for " + str(adjusteddamage.damage) + " damage!")
	
	return adjusteddamage

func DamageOneRow(actionfromqueue:ActionforQueue, damage :int, row:Entity.row_line) -> ActionResult:
	var actionowner :Entity = actionfromqueue.owner
	var adjusteddamage : ActionResult
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	actionowner.MPCost(skillfile)

	#apply scaling from mods and then also the skills level and modifiers. 
	#If a damage value is passsed, then override this calculation.
	if damage == 0:
		for n in skillfile.stat_scaling:
			damage += actionowner.Stat(n)
		damage = int((damage +(skill_level * scaling)) * MODIFIER)

	for target in skillowner.get_enemy_targets():
		if target.row == row and target.stats[Entity.stat.HP] != 0:
			adjusteddamage = await actionowner.Damage(target, damage, skillfile.skill_damage_type)
			if not adjusteddamage.missed:
				actionowner.BattleLog(target.charname + " is hit for " + str(adjusteddamage.damage) + " damage!")
			await skillowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout

	
	#note this only returns data on the last hit. May not be useful.
	return adjusteddamage

func DamageAllEnemies(actionfromqueue:ActionforQueue, damage :int) -> ActionResult:
	var actionowner :Entity = actionfromqueue.owner
	var adjusteddamage : ActionResult
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	actionowner.MPCost(skillfile)
	
	#apply scaling from mods and then also the skills level and modifiers. 
	#If a damage value is passsed, then override this calculation.
	if damage == 0:
		for n in skillfile.stat_scaling:
			damage += actionowner.Stat(n)
		damage = int((damage +(skill_level * scaling)) * MODIFIER)

	for target in skillowner.get_enemy_targets():
		if target.stats[Entity.stat.HP] != 0:
			adjusteddamage = await actionowner.Damage(target, damage, skillfile.skill_damage_type)
			if not adjusteddamage.missed:
				actionowner.BattleLog(target.charname + " is hit for " + str(adjusteddamage.damage) + " damage!")
			await skillowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout
	
	#note this only returns data on the last hit. May not be useful.
	return adjusteddamage

func HealOneAlly(actionfromqueue:ActionforQueue, amount :int) -> void:
	var actionowner :Entity = actionfromqueue.owner
	var target: Entity = actionfromqueue.target
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	#apply scaling from mods and then also the skills level and modifiers
	#If a value is passsed, then override this calculation.
	if amount == 0:
		for n in skillfile.stat_scaling:
			amount += actionowner.Stat(n)
		amount = int((amount + (skill_level * scaling)) * MODIFIER)

	var action_result = ActionResult.new()
	action_result.target = target
	action_result.attacker = skillowner
	action_result.heal_amount = amount
	action_result.overheal = target.Stat(Entity.stat.HP) + amount - target.Stat(Entity.stat.MAXHP)
	action_result.healed = true
	
	if target.stats[Entity.stat.HP] == 0:
		actionowner.CombatGUI.BattleLog("This target must be raised from the dead first")
	else:
		target.get_healed(amount)
		actionowner.MPCost(skillfile)
		actionowner.BattleLog(actionowner.charname + " heals " + target.charname + " for " + str(amount) + "!")
		await actionowner.Combat.AurasCheck(action_result)




func HealOneRow(actionfromqueue:ActionforQueue, amount :int) -> void:
	pass
	
func HealAllAllies(actionfromqueue:ActionforQueue, amount :int) -> void:
	var actionowner :Entity = actionfromqueue.owner
	var skill_level = PlayerData.GetSkillLevel(actionowner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	
	#apply scaling from mods and then also the skills level and modifiers
	#If a value is passsed, then override this calculation.
	if amount == 0:
		for n in skillfile.stat_scaling:
			amount += actionowner.Stat(n)
		amount = int((amount + (skill_level * scaling)) * MODIFIER)
	
	for n in skillowner.get_party_targets():
		if n.stats[Entity.stat.HP] == 0:
			actionowner.CombatGUI.BattleLog("This target must be raised from the dead first")
		else:
			n.get_healed(amount)
			actionowner.MPCost(skillfile)
	actionowner.MPCost(skillfile)
	actionowner.BattleLog(actionowner.charname + " Restores the parties health for " + str(amount) + "!")
