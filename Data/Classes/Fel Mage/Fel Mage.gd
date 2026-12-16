extends Entity

var skill_book: SkillDict.books = SkillDict.books.FEL_MAGE


#PASSIVES
 
#STATS
var stat_scaling = {
		stat.HP: stat_scale.D,
		stat.MP: stat_scale.S,
		stat.MAXHP: stat_scale.D,
		stat.MAXMP: stat_scale.S,
		stat.STR: stat_scale.F,
		stat.DEX: stat_scale.F,
		stat.DEF: stat_scale.E,
		stat.INT: stat_scale.S,
		stat.FTH: stat_scale.A,
		stat.RES: stat_scale.S,
		stat.EVD: stat_scale.A,
		stat.ACC: stat_scale.B,
		stat.SPD: stat_scale.B,
		stat.CRIT: stat_scale.B,
		stat.CRITDMG: stat_scale.F,
		stat.HATE: stat_scale.F
	}
var job_description = "The Fel Mage is destruction incarnate. \n\nMaster of all elements, and capable of raining massive damage down upon foes regardless of their resistances or position. Their ability to recover MP also makes them excellent sustainers for long journies. \n\nHowever Fel Mage's lack much in the way of defenses, and must be protected. "
