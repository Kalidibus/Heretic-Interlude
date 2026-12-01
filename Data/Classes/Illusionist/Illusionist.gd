extends Entity
#Passives
var MISTBORNE_active = false
var MISTBORNE_active_count = 0
var SHAPESINTHEFOG = true
var DECEIT: int = 0


#STATS
var stat_scaling = {
		stat.HP: stat_scale.B,
		stat.MP: stat_scale.S,
		stat.MAXHP: stat_scale.B,
		stat.MAXMP: stat_scale.S,
		stat.STR: stat_scale.D,
		stat.DEX: stat_scale.D,
		stat.DEF: stat_scale.C,
		stat.INT: stat_scale.S,
		stat.FTH: stat_scale.A,
		stat.RES: stat_scale.A,
		stat.EVD: stat_scale.B,
		stat.ACC: stat_scale.B,
		stat.SPD: stat_scale.B,
		stat.CRIT: stat_scale.F,
		stat.CRITDMG: stat_scale.F,
		stat.HATE: stat_scale.C
	}
var job_description = "The Illusionist Vocation channels the art of silver mist to protect the party with high Evasion. \n\nFocusing on a variety of ways to confuse enemies and help the party avoid fatal blows, the Illusionist is an unconventional, but highly effective tank in the right encounter. Evading attacks grants the Illusionist a resource called [b]Deceit[/b] which allows for the execution of potent Confusing abilities. \n\nEnemies that are highly resistant to blind or confusion may have an easier time finding their mark against an Illusionist."


#func ConnectSignals():
#	SignalBus.dodged.connect(_on_dodge)
func Turn():
	#Check Mistborne status and decriment if needed
	if MISTBORNE_active == true: 
		MISTBORNE_active_count -= 1
		if MISTBORNE_active_count == 0: 
			MISTBORNE_active = false
			CombatGUI.BattleLog("Mistborne is no longer active")
	super.Turn()

func _on_dodge(defender, attacker):
	if defender == self: 
		DECEIT += 1
		CombatGUI.BattleLog(charname + " accumulates Deceit! Current Deceit is " + str(DECEIT))
		if SHAPESINTHEFOG == true:
			if await CheckMiss(attacker) == true:
				var damage = await Damage(attacker, Stat(stat.INT), damage_type.DEEP)
				CombatGUI.BattleLog(charname + " counter-attacks " + attacker.charname + " for " + str(damage) + "!" )
	else: pass #can add a check here to see if passive is enabled to allow countering for whole party.
