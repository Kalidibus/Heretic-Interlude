extends SkillActions

var skill_action_id: StringName = &"shade-s003"
var mpcost:int = 0


func queue():
	var skillfile: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	mpcost = skillfile.skill_mp_cost #saves for execute()
	
	if skillowner.MPCheck(skillfile) == false: return 
	else: CombatGUI.QueueAction(skillowner, self)
	
func execute(actionfromqueue :ActionforQueue):
	var actionowner :Entity = actionfromqueue.owner
	#var target :Entity = actionfromqueue.target
	
	var e = actionowner.get_enemy_targets()
	actionowner.MPCost(mpcost)
	actionowner.CombatGUI.BattleLog(actionowner.charname + " fires a Bladed Volley!")
	for target in e:
		if target.stats[Entity.stat.HP] != 0 and target.row == Entity.row_line.BACK:
			var adjusteddamage = await actionowner.Damage(target, actionowner.Stat(Entity.stat.SPD) * MODIFIER, Entity.damage_type.SLASH)
			actionowner.CombatGUI.BattleLog(target.charname + " is hit for " + str(adjusteddamage.damage) + " damage!")
			await actionowner.get_tree().create_timer(0.5).timeout
	actionowner.CombatGUI.BattleLog("The volley concludes...")
	actionowner.CloseTurn()
