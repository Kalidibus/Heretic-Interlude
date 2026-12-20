extends SkillActions
var skill_action_id: StringName = &"pylon-s01"



func queue():
	CombatGUI.QueueAction(skillowner, self)
	MODIFIER = 2
	
func execute(actionfromqueue):
	var target = actionfromqueue.target
	var actionowner = actionfromqueue.owner
	
	if await actionowner.CheckMiss(target): return
	var result = await actionowner.Damage(target, MODIFIER * actionowner.Stat(Entity.stat.STR), Entity.damage_type.IMPACT)
	actionowner.BattleLog("The " + actionowner.charname + " emits a bloodcurdling shriek and bludgeons " + target.charname + " fiercly for " + str(result.damage) + " damage!!!")
	#target.AttemptStatusAilment(Entity.status_effects.STUN, 0, 0, 0) #disabling until it stops breaking the game
	actionowner.CloseTurn()
