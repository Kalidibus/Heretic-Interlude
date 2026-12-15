extends SkillActions
var skill_action_id: StringName = &"misalign-s02"

func queue():
	CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue):
	var actionowner = actionfromqueue.owner
	actionowner.BattleLog(actionowner.charname + " infuses the enemy party with vigor!")

	#gives it back to enemies
	for e : Entity in actionowner.get_enemy_targets():
		if e == self: pass
		e.StatMod(Entity.stat.STR, 1.25, 3)
		e.StatMod(Entity.stat.DEX, 1.25, 3)
		e.StatMod(Entity.stat.DEF, 1.25, 3)
		actionowner.CombatGUI.BattleLog(actionowner.charname + " invigorates " + e.charname + "! Physical damage and defenses bolstered!")
		await actionowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout
	actionowner.CloseTurn()
