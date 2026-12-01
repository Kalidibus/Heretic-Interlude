extends Entity

var skill_book: SkillDict.books = SkillDict.books.SHADE_HUNTER

#STATS
var stat_scaling = {
		stat.HP: stat_scale.B,
		stat.MP: stat_scale.B,
		stat.MAXHP: stat_scale.B,
		stat.MAXMP: stat_scale.B,
		stat.STR: stat_scale.C,
		stat.DEX: stat_scale.S,
		stat.DEF: stat_scale.C,
		stat.INT: stat_scale.C,
		stat.FTH: stat_scale.C,
		stat.RES: stat_scale.B,
		stat.ACC: stat_scale.S,
		stat.EVD: stat_scale.A,
		stat.SPD: stat_scale.A,
		stat.CRIT: stat_scale.F,
		stat.CRITDMG: stat_scale.F,
		stat.HATE: stat_scale.D
	}
var job_description = "Striking from the shadows, the Strider's tainted arrows weaken enemies and leave them vulnerable to ally attacks. \n\nThe Strider vocation is an excellent addition to parties that need debuffing capabilities to take on stronger foes. In addition, various attacks target the enemy back row effectively, dealing significant damage in groups. A solid unit capable of fitting into most party compositions. \n\nThe Strider is less effective against units resistant to Burn or Poison."
