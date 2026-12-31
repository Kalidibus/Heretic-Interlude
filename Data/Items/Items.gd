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
	footwear = 11,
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
	greatshield = 1, #Fortress - 3x DEF
	arcana = 2, #Fel Mage - 3X INT
	polearm = 3,
	reliquary = 4, #Cleric 2x FTH, 1x STR
	greathammer = 5, #War Mage 2x INT, 2x STR
	staff = 6, #Illusionist, 3X EVD
	glaive = 7,
	makeshift = 19,
	bow = 20, #Strider, 2X DEX, 1X ACC
	war_gauntlets = 21, #Bastard Fist, 2X STR, 1X SPD
	chakram = 22, # Dancer, 2X ACC, 1X STR
	katana = 23 #Samurai, 2X DEX, 1X SPD
	
}

enum slot {
	none = 0,
	head = 1,
	body = 2,
	main_hand = 3,
	off_hand = 4,
	#gloves = 5,
	footwear = 6,
	glories = 8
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

@export var total_weapon_damage: int = 10
@export var weapon_stat_spread: Array [Entity.stat] = [Entity.stat.STR, Entity.stat.SPD, Entity.stat.DEX]

# These are IDs for abilities/traits that your game code will resolve.
@export var granted_ability_ids: Dictionary[SkillClass, int] = {}
#@export var passive_trait_ids: Array[StringName] = []

@export var requirements_to_build: Dictionary[StringName, int] = {}
@export var class_unlocks: String
@export var item_unlocks: StringName
