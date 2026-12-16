extends SkillActions

var skill_action_id: StringName = &"fortress-s003"

func combat_start(passive_owner:Entity, party:Array, enemies:Array):
	var skillfile: SkillClass = SkillDict.skills_by_id.get(skill_action_id)
	var amount_to_modify = (1  + (PlayerData.GetSkillLevel(passive_owner, skillfile.skill_id) * skillfile.skill_level_scaling)) * MODIFIER


	passive_owner.stats[Entity.stat.DEF] = int(passive_owner.stats[Entity.stat.DEF] * (amount_to_modify)) #include scaling from level
	passive_owner.stats[Entity.stat.HATE] = int(passive_owner.stats[Entity.stat.HATE] * (amount_to_modify)) #* skill_list[skillid.Fort01][skill.current_level])
