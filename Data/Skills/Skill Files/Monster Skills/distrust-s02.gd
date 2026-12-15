extends SkillActions
var skill_action_id: StringName = &"distrust-s02"

func _ready() -> void:
	defending = true
	
func queue():
	CombatGUI.QueueAction(skillowner, self)

func execute(actionfromqueue):
	var actionowner = actionfromqueue.owner
	
	actionowner.StatMod(Entity.stat.EVD, 1.5, 0)
	actionowner.BattleLog("The " + actionowner.charname + " shirks away in terror...")
	actionowner.CloseTurn()
