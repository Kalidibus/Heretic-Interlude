extends Entity

var skill_book: SkillDict.books = SkillDict.books.SHADE_HUNTER

#STATS
var starting_stats = {
		stat.HP: 60,
		stat.MP: 60,
		stat.MAXHP: 60,
		stat.MAXMP: 60,
		stat.STR: 50,
		stat.DEX: 80,
		stat.DEF: 20,
		stat.INT: 30,
		stat.FTH: 30,
		stat.RES: 50,
		stat.ACC: 80,
		stat.EVD: 40,
		stat.SPD: 100,
		stat.CRIT: 10,
		stat.CRITDMG: 1.5
	}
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
