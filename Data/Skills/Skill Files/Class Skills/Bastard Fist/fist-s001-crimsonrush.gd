extends SkillActions

var skill_action_id: StringName = &"fist-s001"

func queue():
	QueueSingleEnemy(skill_action_id)
	
func execute(actionfromqueue :ActionforQueue):
	
	for number in range(3):
		await DamageSingleEnemy(actionfromqueue, 0)
		if not number == 2: #needed to prevent extra timer doubling up after attacks.
			await skillowner.get_tree().create_timer(Globals.PLAY_SPEED).timeout
	
	skillowner.resources[&"crimsoncombo"] = 1
	
	skillowner.CloseTurn()
