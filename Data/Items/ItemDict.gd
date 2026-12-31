extends Node

@export var items: Array[ItemClass]
const ITEMS_DIR := "res://Items/Item Files"

var items_by_id: Dictionary = {}


var weapon_subtype_dictionary: Dictionary[ItemClass.subtype, Array] = {
	ItemClass.subtype.sword: [Entity.stat.STR, Entity.stat.DEX],
	ItemClass.subtype.greatshield: [Entity.stat.DEF],
	ItemClass.subtype.arcana: [Entity.stat.INT],
	ItemClass.subtype.polearm: [Entity.stat.STR, Entity.stat.DEX],
	ItemClass.subtype.reliquary: [Entity.stat.FTH, Entity.stat.FTH, Entity.stat.STR],
	ItemClass.subtype.greathammer: [Entity.stat.INT, Entity.stat.STR],
	ItemClass.subtype.staff: [Entity.stat.EVD],
	ItemClass.subtype.glaive: [],
	ItemClass.subtype.makeshift: [],
	ItemClass.subtype.bow: [Entity.stat.DEX, Entity.stat.DEX, Entity.stat.ACC],
	ItemClass.subtype.war_gauntlets: [Entity.stat.STR, Entity.stat.STR, Entity.stat.SPD],
	ItemClass.subtype.chakram: [Entity.stat.ACC, Entity.stat.ACC, Entity.stat.STR],
	ItemClass.subtype.katana: [Entity.stat.DEX, Entity.stat.DEX, Entity.stat.SPD],
}

func _ready() -> void:
	for path in _get_files_recursive(ITEMS_DIR):
		if path.get_extension() == "tres":
			var item := load(path) as ItemClass
			items_by_id[item.item_id] = item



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


func get_item(id: StringName) -> ItemClass:
	return items_by_id.get(id)

func get_item_name(id: StringName) -> ItemClass:
	return items_by_id.get(id).item_name


func RollWeapon(id: StringName) -> InventoryItem:
	if items_by_id.get(id).type == ItemClass.type.weapon:
		var new_wep = InventoryItem.new()
		var rng = weapon_subtype_dictionary.keys().pick_random()
		var subtype_name := String(ItemClass.subtype.find_key(rng)).replace("_", " ").capitalize()
		
		new_wep.item_name = items_by_id.get(id).item_name + " " + subtype_name
		new_wep.item_id = id
		new_wep.weapontype = rng
		new_wep.stats = weapon_subtype_dictionary[rng]
		
		return new_wep
	else:
		var item = InventoryItem.new()
		item.item_id = id
		return item

func ReturnWeaponStatDict(weapon: StringName) -> Dictionary[Entity.stat, int]:
	var equipment_file = items_by_id.get(weapon)
	var stats: Array[Entity.stat] = equipment_file.weapon_stat_spread
	var total: int = equipment_file.total_weapon_damage
	var statdict: Dictionary[Entity.stat, int] = {}

	if not stats.is_empty():
		var base := total / stats.size()
		var remainder := total % stats.size()

		for i in stats.size():
			var stat := stats[i]
			statdict[stat] = statdict.get(stat, 0) + base + (1 if i < remainder else 0)

	print(statdict)
	return statdict
