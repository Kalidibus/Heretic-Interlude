extends SkillActions
var skill_action_id: StringName = &"pylon-s02"

func _ready() -> void:
	defending = true
	MODIFIER = 1.5
	
func queue():
	CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue):
	var actionowner = actionfromqueue.owner
	
	actionowner.StatMod(Entity.stat.DEF, MODIFIER, 0)
	actionowner.BattleLog("The " + actionowner.charname + " folds it's body up defensively...")
	actionowner.CloseTurn()
