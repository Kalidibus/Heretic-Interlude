extends Node

var queuedactions = []

var active_character
var action
var target
var combatover = false

@onready var Combat = $/root/Combat

signal turn_done

func PlayRound():
	queuedactions.sort_custom(Callable(self,"SortbySpeed"))
	
	for n :ActionforQueue in queuedactions: #read the queued action array of dictionaries, and call the function that it's tied to on the character the funcref was tied to.
		if Combat.CheckWin() == true:
			combatover = true
			break
		elif n.owner.dead == true: 
			pass
		elif n.owner.status.has(Entity.status_effects.STUN):
			n.owner.status.erase(Entity.status_effects.STUN)
			%CombatGUI.BattleLog(n.owner.charname + " misses their turn...")
			await get_tree().create_timer(Globals.PLAY_SPEED).timeout
		elif n.target != null and n.target.dead == true: # and SkillDict.skills_by_id.get(n.action.skill_action_id).skill_tags.has(SkillClass.tags.RAISE) == false:
			%CombatGUI.BattleLog("Nothing to target...")
			await get_tree().create_timer(Globals.PLAY_SPEED).timeout
		else: 
			Execute(n)
			await self.turn_done
	
	queuedactions = [] #reset the queue
	if combatover == false: Combat.MainBattleLoop() #call next round if combat hasn't ended

func SortbySpeed(a, b):
	return a["speed"] > b["speed"]

func Execute(actionfromqueue: ActionforQueue):
	actionfromqueue.owner["combatlabel"].set_self_modulate("4bff0a")
	for n in Combat.auras:
		await n.on_turn_start(actionfromqueue)
	await actionfromqueue.action.execute(actionfromqueue)
	for n in Combat.auras:
		await n.on_turn_end(actionfromqueue)
	
	if actionfromqueue.owner.dead != true:
		await actionfromqueue.owner.turn_complete
	else:
		await get_tree().create_timer(Globals.PLAY_SPEED).timeout
	actionfromqueue.owner["combatlabel"].set_self_modulate("ffffff")
	emit_signal("turn_done")
