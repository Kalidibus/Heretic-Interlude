class_name ItemClass
extends Resource

enum type {
	weapon = 0,
	armour = 2,
	accessory = 3,
	loot = 4,
	blueprint = 5,
	other = 6
}

enum subtype {
	#ARMOUR
	head = 8,
	body = 9,
	gloves = 10,
	pants = 11,
	ring = 12,
	necklace = 13,
	
	#OTHER
	component = 14,
	consumable = 15,
	augments = 16,
	key = 17,
	blueprint = 18,
	
	#WEAPONS
	sword = 0,
	shield = 1,
	axe = 2,
	polearm = 3,
	arcana = 4,
	hammer = 5,
	stave = 6,
	glaive = 7,
	makeshift = 19,
	bow = 20,
	war_gauntlets = 21
}

enum slot {
	none = 0,
	head = 1,
	body = 2,
	main_hand = 3,
	off_hand = 4,
	gloves = 5,
	pants = 6,
	necklace = 7,
	ring = 8
}

enum rarity {
	common = 0,
	uncommon = 1,
	rare = 2,
	legendary = 3
}

enum uses {
	none = 0,
	everywhere = 1,
	field_only = 2,
	combat_only = 3
}

@export var item_id: StringName
@export var item_type: type
@export var item_subtype: subtype
@export var item_slot: slot
@export var item_name: String
@export_multiline var description: String = "placeholder"
@export var sell_value: int = 1
@export var purchase_price: int = 50
@export var item_rarity: rarity
@export var weapon_damage_modifiers: Dictionary[Entity.damage_type, int] = {}
@export var can_be_used: uses
@export var can_be_sold: bool = true
@export var effect_on_use: SkillClass

# Use stat names as keys, such as &"FTH" or &"STR".
@export var stat_modifiers: Dictionary[Entity.stat, int] = {}

# These are IDs for abilities/traits that your game code will resolve.
@export var granted_ability_ids: Dictionary[SkillClass, int] = {}
#@export var passive_trait_ids: Array[StringName] = []

@export var requirements_to_build: Dictionary[StringName, int] = {}
@export var class_unlocks: String
@export var item_unlocks: StringName
