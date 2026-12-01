extends Entity
var skill_book: SkillDict.books = SkillDict.books.DANCER

#STATS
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
