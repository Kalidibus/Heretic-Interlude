class_name MonsterClass
extends Resource

@export var sprite: CompressedTexture2D
@export var monster_id: StringName 
@export var monster_name: String
@export_multiline var description: String = "placeholder"

@export var sprite_scale_front: float = 1
@export var sprite_scale_back: float = 1

@export var level: int = 1
@export var weapontype = Entity.damage_type.IMPACT
@export var row : Entity.row_line = Entity.row_line.FRONT

@export var attack_list: Dictionary[StringName, int] = {&"pylon-s02" : 100}#Attack, and percentage chance to use that particular attack

@export var xp_reward_range:Vector2 = Vector2(15,25)
@export var money_reward_range:Vector2 = Vector2(5,20)
@export var unique_loot_table: bool = false
@export var loot_table: Dictionary[StringName, Vector2] #would be good to change to reference actual loot table files later. int is percentage chance for that drop.



@export var stats: Dictionary[Entity.stat, Entity.stat_scale] = {
	Entity.stat.HP : Entity.stat_scale.C,
	Entity.stat.MP: Entity.stat_scale.C,
	Entity.stat.MAXHP : Entity.stat_scale.C,
	Entity.stat.MAXMP: Entity.stat_scale.C,
	Entity.stat.STR: Entity.stat_scale.C,
	Entity.stat.DEF: Entity.stat_scale.C,
	Entity.stat.DEX: Entity.stat_scale.C,
	Entity.stat.FTH: Entity.stat_scale.C,
	Entity.stat.INT: Entity.stat_scale.C,
	Entity.stat.SPD: Entity.stat_scale.C,
	Entity.stat.RES: Entity.stat_scale.C,
	Entity.stat.ACC: Entity.stat_scale.C,
	Entity.stat.EVD: Entity.stat_scale.C,
	Entity.stat.CRIT: Entity.stat_scale.C,
	Entity.stat.CRITDMG: Entity.stat_scale.C
	}
@export var statres: Dictionary[Entity.status_effects, int] = {
		Entity.status_effects.POISON: 20,
		Entity.status_effects.STUN: 50,
		Entity.status_effects.BURN: 20,
		Entity.status_effects.BLIND: 20,
		Entity.status_effects.SEAL: 20
		}
		
#Positive numbers increase resistance. Negative numbers do bonus damage
#leave TRUE at 0
@export var damageres: Dictionary[Entity.damage_type, int] = {
		Entity.damage_type.IMPACT: 0,
		Entity.damage_type.SLASH: 0,
		Entity.damage_type.PIERCE: 0,
		Entity.damage_type.FEL: 0,
		Entity.damage_type.INFERNAL: 0,
		Entity.damage_type.LEVIN: 0,
		Entity.damage_type.DEEP: 0,
		Entity.damage_type.ERDE: 0,
		Entity.damage_type.VIRTUOS: 0,
		Entity.damage_type.TRUE: 0
		}
