extends SkillActions

var skill_action_id: StringName = &"fortress-s005"

func queue():
	QueueNoTarget(skill_action_id)

func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner

	CombatGUI.BattleLog(actionowner.charname + " smashes her shields into the ground, destabilizing enemy lines!")
	
	for target in skillowner.get_enemy_targets():
			actionfromqueue.target = target
			DamageSingleEnemy(actionfromqueue, 0)
			target.StatMod(Entity.stat.STR, 30, 1)
			CombatGUI.BattleLog(target.charname + " STR Decreased!")
			await actionowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout
	actionowner.CloseTurn()
