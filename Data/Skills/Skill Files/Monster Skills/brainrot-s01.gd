extends SkillActions
var skill_action_id: StringName = &"brainrot-s01"

func queue():
	CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue):
	var target = actionfromqueue.target
	var actionowner = actionfromqueue.owner

	if await actionowner.CheckMiss(target): return
	var dealt_damage = await actionowner.Damage(target, actionowner.Stat(Entity.stat.DEX), Entity.damage_type.PIERCE) 
	actionowner.BattleLog("The " + actionowner.charname + " pierces " + target.charname + " with venomous needles for " + str(dealt_damage.damage) + " damage!")
	target.AttemptStatusAilment(Entity.status_effects.POISON, 10, 3, -30)
	actionowner.CloseTurn()
