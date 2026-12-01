extends Entity

var skill_book: SkillDict.books = SkillDict.books.REDEEMER

#STATS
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
