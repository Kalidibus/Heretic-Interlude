extends Entity
var skill_book: SkillDict.books = SkillDict.books.DANCER

#STATS
var starting_stats = {
		stat.HP: 100,
		stat.MP: 80,
		stat.MAXHP: 100,
		stat.MAXMP: 80,
		stat.STR: 70,
		stat.DEX: 50,
		stat.DEF: 20,
		stat.INT: 20,
		stat.FTH: 30,
		stat.RES: 50,
		stat.ACC: 40,
		stat.EVD: 40,
		stat.SPD: 70,
		stat.CRIT: 10,
		stat.CRITDMG: 1.5
		}
var stat_scaling = {
		stat.HP: stat_scale.B,
		stat.MP: stat_scale.C,
		stat.MAXHP: stat_scale.B,
		stat.MAXMP: stat_scale.C,
		stat.STR: stat_scale.A,
		stat.DEX: stat_scale.B,
		stat.DEF: stat_scale.B,
		stat.INT: stat_scale.D,
		stat.FTH: stat_scale.D,
		stat.RES: stat_scale.C,
		stat.ACC: stat_scale.B,
		stat.EVD: stat_scale.B,
		stat.SPD: stat_scale.A,
		stat.CRIT: stat_scale.F,
		stat.CRITDMG: stat_scale.F,
		stat.HATE: stat_scale.C
	}

var job_description = "A whirlwind of blades that bolsters the parties damage. \n\nDancer's are a potent addition to any party, especially those focused on physical damage types. Using a variety of dances, they bolster damage and MP regeneration, or follow up with ally attacks to devestating effect. \n\nThey are less effective at bolstering the abilities of Casters."
