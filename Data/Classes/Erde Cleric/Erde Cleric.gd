extends Entity

var skill_book: SkillDict.books = SkillDict.books.REDEEMER

#STATS
var starting_stats = {
		stat.HP: 75,
		stat.MAXHP: 75,
		stat.MP: 125,
		stat.MAXMP: 125,
		stat.STR: 45,
		stat.DEX: 20,
		stat.DEF: 50,
		stat.INT: 75,
		stat.FTH: 125,
		stat.RES: 100,
		stat.ACC: 50,
		stat.EVD: 20,
		stat.SPD: 75,
		stat.CRIT: 10,
		stat.CRITDMG: 1.5
	}
var stat_scaling = {
		stat.HP: stat_scale.B,
		stat.MP: stat_scale.A,
		stat.MAXHP: stat_scale.B,
		stat.MAXMP: stat_scale.A,
		stat.STR: stat_scale.A,
		stat.DEX: stat_scale.C,
		stat.DEF: stat_scale.C,
		stat.INT: stat_scale.B,
		stat.FTH: stat_scale.S,
		stat.RES: stat_scale.S,
		stat.ACC: stat_scale.B,
		stat.EVD: stat_scale.B,
		stat.SPD: stat_scale.B,
		stat.CRIT: stat_scale.F,
		stat.CRITDMG: stat_scale.F,
		stat.HATE: stat_scale.D
	}
var job_description = "The Redeemer is a healer capable of powerful restorations. \n\nThe party can safely soak massive damage with minimal fear while a Redeemer is present, as they are one of the most powerful healing Vocations known. \n\nTheir high focus on healing leaves them unable to contribute much to offense."

func _ready():
	skill_list = {
		skillid.Erde04: {skill.name: "Resurrect",
			skill.desc: "Raises one ally from the dead.",
			skill.max_level: 5,
			skill.parent_unlock_level: 1,
			skill.current_level: 0}
		}

#SKILLS


func Resurrect():
	if MPCheck(50) == false: return
	else: CombatGUI.AllyTargetList("Raise")
func Raise(target): #any function that revives needs to be called Raise so it doesn't get canceled by the auto-queue
	if target.stats[stat.HP] != 0:
		#CloseTurn(str(target.charname) + " is not dead!")
		CloseTurn()
		
	else:
		var heal =  Stat(stat.FTH) * 4 * (1 + (0.1 *skill_list[skillid.Erde04][skill.current_level]))
		Revive(target, heal)
		MPCost(50)
		#CloseTurn(str(charname) + " blesses " + str(target.charname) + " with the bounty of the forest, healing her for " + str(heal) + " HP!")
		CloseTurn()
		
	
