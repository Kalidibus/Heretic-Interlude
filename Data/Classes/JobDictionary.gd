extends Node

var job_dictionary
enum resources {charname, node, resource, splash, splash_pos, profile, label, skill_tree, job_id}
enum stats {
	HP = 0,
	MAXHP = 1,
	MP = 2,
	MAXMP = 3,
	STR = 4,
	DEF = 5,
	DEX = 6,
	RES = 7,
	INT = 8,
	FTH = 9,
	EVD = 10,
	ACC = 11,
	SPD = 12,
	CRIT = 13,
	CRITDMG = 14,
	HATE = 15,
}
enum stat_scale {
	F = 0,
	E = 1,
	D = 2,
	C = 3,
	B = 4,
	A = 5,
	S = 6,
}

const S = 10
const A = 9
const B = 8
const C = 7
const D = 6
const E = 5
const F = 4

const JOBS_DIR := "res://Classes/Job Files"

var jobs_by_id: Dictionary = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for path in _get_files_recursive(JOBS_DIR):
		if path.get_extension() == "tres":
			var job := load(path) as JobsClass
			jobs_by_id[job.job_id] = job
	
	
	job_dictionary = {
		"0" = {resources.charname: "Fortress",
			resources.job_id: &"j0001",
			resources.node: $"Fortress",
			resources.resource: "res://Classes/Fortress/Fortress.tscn",
			resources.splash: "res://Assets/Classes/Fortress/Fortress-splash.png",
			resources.splash_pos: Vector2(1700, 511),
			resources.profile: "res://Assets/Classes/Fortress/Fortress-profile.png",
			resources.label: "res://Assets/Classes/Fortress/Fortress-PartyLabel.png",
			resources.skill_tree: "res://Classes/Fortress/SkillTree-Fortress.tscn"},
		"1" = {resources.charname: "Fel Mage",
			resources.job_id: &"j0002",
			resources.node: $"Fel Mage",
			resources.resource: "res://Classes/Fel Mage/Fel Mage.tscn",
			resources.splash: "res://Assets/Classes/Fel Mage/Fel Mage-splash.png",
			resources.splash_pos: Vector2(1699, 443),
			resources.profile: "res://Assets/Classes/Fel Mage/Fel Mage-profile.png",
			resources.label: "res://Assets/Classes/Fel Mage/Fel Mage-PartyLabel.png",
			resources.skill_tree: "res://Classes/Fel Mage/SkillTree-FelMage.tscn"},
		"2" = {resources.charname: "Bastard Fist",
			resources.job_id: &"j0003",
			resources.node: $"Bastard Fist",
			resources.resource: "res://Classes/Bastard Fist/Bastard Fist.tscn",
			resources.splash: "res://Assets/Classes/Bastard Fist/Bastard Fist-splash.png",
			resources.splash_pos: Vector2(1677, 609),
			resources.profile: "res://Assets/Classes/Bastard Fist/Bastard Fist-profile.png",
			resources.label: "res://Assets/Classes/Bastard Fist/Bastard Fist-PartyLabel.png",
			resources.skill_tree: "res://Classes/Bastard Fist/SkillTree-BastardFist.tscn"},
		"3" = {resources.charname: "Strider",
			resources.job_id: &"j0004",
			resources.node: $"Shade Hunter",
			resources.resource: "res://Classes/Shade Hunter/Shade Hunter.tscn",
			resources.splash: "res://Assets/Classes/Shade Hunter/Shade Hunter-splash.png",
			resources.splash_pos: Vector2(1820, 473),
			resources.profile: "res://Assets/Classes/Shade Hunter/Shade Hunter-profile.png",
			resources.label: "res://Assets/Classes/Shade Hunter/Shade Hunter-PartyLabel.png",
			resources.skill_tree: "res://Classes/Shade Hunter/SkillTree-ShadeHunter.tscn"},
		"4" = {resources.charname: "Redeemer",
			resources.job_id: &"j0005",
			resources.node: $"Erde Cleric",
			resources.resource: "res://Classes/Erde Cleric/Erde Cleric.tscn",
			resources.splash: "res://Assets/Classes/Erde Cleric/Cleric-splash.png",
			resources.splash_pos: Vector2(1696, 511),
			resources.profile: "res://Assets/Classes/Erde Cleric/Cleric-profile.png",
			resources.label: "res://Assets/Classes/Erde Cleric/Cleric-PartyLabel.png",
			resources.skill_tree: "res://Classes/Erde Cleric/SkillTree-ErdeCleric.tscn"},
		"5" = {resources.charname: "Dancer",
			resources.job_id: &"j0006",
			resources.node: $"Dancer",
			resources.resource: "res://Classes/Dancer/Dancer.tscn",
			resources.splash: "res://Assets/Classes/Dancer/Dancer-splash.png",
			resources.splash_pos: Vector2(1696, 511),
			resources.profile: "res://Assets/Classes/Dancer/Dancer-profile.png",
			resources.label: "res://Assets/Classes/TBD-PartyLabel.png",
			resources.skill_tree: "res://Classes/Dancer/SkillTree-Dancer.tscn"},
		"6" = {resources.charname: "Illusionist",
			resources.node: $"Illusionist",
			resources.resource: "res://Classes/Illusionist/Illusionist.tscn",
			resources.splash: "res://Assets/Classes/Illusionist/Illusionist-splash.png",
			resources.splash_pos: Vector2(1696, 511),
			resources.profile: "res://Assets/Classes/Illusionist/Illusionist-profile.png",
			resources.label: "res://Assets/Classes/TBD-PartyLabel.png",
			resources.skill_tree: "res://Classes/Illusionist/SkillTree-Illusionist.tscn"},
		"7" = {resources.charname: "Samurai",
			resources.node: $"Samurai",
			resources.resource: "res://Classes/Saumrai/Samurai.tscn",
			resources.splash: "res://Assets/Classes/Samurai/Samurai-splash.png",
			resources.splash_pos: Vector2(1696, 511),
			resources.profile: "res://Assets/Classes/Samurai/Samurai-profile.png",
			resources.label: "res://Assets/Classes/TBD-PartyLabel.png"},
		"8" = {resources.charname: "War Mage",
			resources.node: $"War Mage",
			resources.resource: "res://Classes/War Mage/War Mage.tscn",
			resources.splash: "res://Assets/Classes/War Mage/War Mage-splash.png",
			resources.splash_pos: Vector2(1696, 511),
			resources.profile: "res://Assets/Classes/War Mage/War Mage-profile.png",
			resources.label: "res://Assets/Classes/TBD-PartyLabel.png"},

}

func _get_files_recursive(directory_path: String) -> Array[String]:
	var paths: Array[String] = []
	var directory := DirAccess.open(directory_path)

	for file_name in directory.get_files():
		paths.append(directory_path.path_join(file_name))
	for subdirectory in directory.get_directories():
		paths.append_array(
			_get_files_recursive(directory_path.path_join(subdirectory))
		)
	return paths
	
func Stats(jobid):
	return job_dictionary[str(jobid)][resources.node].starting_stats

func Starting_Stats(jobid):
	var stat_dict = {}
	for stat in Entity.stat.values():
		var statscale = job_dictionary[str(jobid)][resources.node].stat_scaling[stat]
		var stat_amount
		
		match statscale:
			Entity.stat_scale.S: stat_amount = S
			Entity.stat_scale.A: stat_amount = A
			Entity.stat_scale.B: stat_amount = B
			Entity.stat_scale.C: stat_amount = C
			Entity.stat_scale.D: stat_amount = D
			Entity.stat_scale.E: stat_amount = E
			Entity.stat_scale.F: stat_amount = F
			
		if stat == Entity.stat.MAXHP or stat == Entity.stat.MAXMP or stat == Entity.stat.HP or stat == Entity.stat.MP: stat_amount = stat_amount * Globals.HPMP_STATMOD_PLAYERS
		if stat == Entity.stat.CRIT: stat_amount = 10
		if stat == Entity.stat.CRITDMG: stat_amount = 1.5
		
		stat_dict[stat] = stat_amount

	return stat_dict

func StatScaling(jobid, stat):
	var statscale = job_dictionary[str(jobid)][resources.node].stat_scaling[stat]
	match statscale:
		Entity.stat_scale.S: return 1.1
		Entity.stat_scale.A: return 1.08
		Entity.stat_scale.B: return 1.06
		Entity.stat_scale.C: return 1.05
		Entity.stat_scale.D: return 1.04
		Entity.stat_scale.E: return 1.02
		Entity.stat_scale.F: return 1
		
		
func JobName(jobid):
	return job_dictionary[str(jobid)][resources.charname]

func JobNode(jobid):
	return job_dictionary[str(jobid)][resources.node]

func JobSplash(jobid):
	return jobs_by_id.get(jobid).job_splash_image
	
func JobTranslate(old_style_jobid) -> StringName:
	return jobs_by_id.get(job_dictionary[str(old_style_jobid)][resources.job_id]).job_id
	
func JobLabel(jobid):
	return job_dictionary[str(jobid)][resources.label]

func JobDesc(jobid):
	return job_dictionary[str(jobid)][resources.node].job_description

func GetUnlocks(jobid):
	return $UnlockRequirements.req[jobid]

func GetHireCost(jobid):
	return job_dictionary[str(jobid)][resources.node].hire_cost

func GetSkillBook(jobid):
	return job_dictionary[str(jobid)][resources.node].skill_book

func JobProfile(jobid):
	return job_dictionary[str(jobid)][resources.profile]
	
func JobSplashPOS(jobid):
	return job_dictionary[str(jobid)][resources.splash_pos]

func JobSkillTree(jobid):
	return job_dictionary[str(jobid)][resources.skill_tree]
