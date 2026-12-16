extends SkillActions

var skill_action_id: StringName = &"felmage-s011"


func combat_start(passive_owner:Entity, party:Array, enemies:Array):
	var skillfile: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	MODIFIER = skillfile.skill_general_modifier
	var skill_level = PlayerData.GetSkillLevel(passive_owner, skillfile.skill_id)
	var scaling = skillfile.skill_level_scaling
	var amount = (1 + (0.1 * (skill_level * scaling))) * MODIFIER


	passive_owner.stats[Entity.stat.INT] = int(passive_owner.stats[Entity.stat.INT] * amount) 
	passive_owner.stats[Entity.stat.MP] = int(passive_owner.stats[Entity.stat.MP] * amount) 
	passive_owner.stats[Entity.stat.MAXMP] = int(passive_owner.stats[Entity.stat.MAXMP] * amount) 
