extends Node


enum zones {ARID1 = 0, ARID2 = 1, ARID3 = 2, DEPTHS1 = 3, DEPTHS2 = 4, DEPTHS3 = 5 }
enum quest {TITLE, DESC, NEEDED_TEXT, NEEDED_QTY, PREREQUISITE}

enum quest_type {NONE, COMPLETE, EXTERMINATE_1, EXTERMINATE_3, EXTERMINATE_5, ASSISSINATE_MAW}

var quest_level_mod : int = 1
var quest_completion_loot_table: LootTable  #this will replace the quest reward function below. Have loot tables as resources and load them per quest / floor.

var current_zone : zones = zones.ARID1
var enemy_loot_table: Dictionary
var treasure_chest_loot_table: LootTable
var event_cell:Dictionary = {}
var no_event:Dictionary = {}
var mining_point_loot_table : LootTable


var active_quest: quest_type = quest_type.NONE
var previous_quest: quest_type = quest_type.NONE

var quest_dictionary : Dictionary = {
	quest_type.NONE: {quest.TITLE: "N/A", quest.DESC: "No active Quests.", quest.NEEDED_TEXT: "", quest.NEEDED_QTY: 0},
	quest_type.COMPLETE: {quest.TITLE: "QUEST COMPLETE", quest.DESC: "Find the Exit", quest.NEEDED_TEXT: "", quest.NEEDED_QTY: 0},
	quest_type.EXTERMINATE_1: {quest.TITLE: "Assassinate", quest.DESC: "Defeat 1 packs of Manifestations.", quest.NEEDED_TEXT: "/1 packs slain.", quest.NEEDED_QTY: 1},
	quest_type.EXTERMINATE_3: {quest.TITLE: "Exterminate", quest.DESC: "Defeat 3 packs of Manifestations.", quest.NEEDED_TEXT: "/3 packs slain.", quest.NEEDED_QTY: 3},
	quest_type.EXTERMINATE_5: {quest.TITLE: "Eradicate", quest.DESC: "Defeat 5 packs of Manifestations.", quest.NEEDED_TEXT: "/5 packs slain.", quest.NEEDED_QTY: 5}
	}
	
var quest_progress: int = 0



func ReturnQuestInfo():
	return quest_dictionary[active_quest]

func StartNewQuest(newquest: quest_type):
	if active_quest == quest_type.NONE:
		active_quest = newquest
	FillTables()

func BattleWon():
	if active_quest == quest_type.EXTERMINATE_1 or active_quest == quest_type.EXTERMINATE_3 or active_quest == quest_type.EXTERMINATE_5:
		quest_progress += 1
		CheckCompletion()

func CheckCompletion():
	if quest_dictionary[active_quest][quest.NEEDED_QTY] == quest_progress:
		previous_quest = active_quest
		Globals.system_message("Quest Complete! Return to Town to claim your rewards.")
		active_quest = quest_type.COMPLETE
		quest_progress = 0

func FillTables():
	var zone_key: String = zones.keys()[current_zone]
	enemy_loot_table = LootTableDict.loot_tables_by_id.get(zone_key+"-Common").loot_table
	quest_completion_loot_table = LootTableDict.loot_tables_by_id.get(zone_key+"-EndofMission")
	treasure_chest_loot_table = LootTableDict.loot_tables_by_id.get(zone_key+"-Treasure")
	mining_point_loot_table = LootTableDict.loot_tables_by_id.get(zone_key+"-Mining")
	
func BonusLoot() -> Dictionary:
	var rng = Globals.RNG()
	var loot_table = quest_completion_loot_table.loot_table
	var options = loot_table.keys()

	options.sort_custom(func(a, b):
		return loot_table[a].y < loot_table[b].y
	)

	var bonusloot: Dictionary = {}

	for option: StringName in options:
		if rng <= loot_table[option].y:
			var inventoryitem
			if ItemDict.items_by_id.get(option).item_type == ItemClass.type.weapon:
				inventoryitem = ItemDict.RollWeapon(option)
			else:
				inventoryitem = option
			
			CharacterChanges.AddtoInventory(inventoryitem, int(loot_table[option].x))
			bonusloot[inventoryitem] = loot_table[option].x
			break

	return bonusloot

func ChestLoot() -> Dictionary:
	var rng = Globals.RNG()
	var loot_table = treasure_chest_loot_table.loot_table
	var options = loot_table.keys()

	options.sort_custom(func(a, b):
		return loot_table[a].y < loot_table[b].y
	)

	var loot: Dictionary = {}

	for option: StringName in options:
		if rng <= loot_table[option].y:
			var item
			
			if ItemDict.items_by_id.get(option).item_type == ItemClass.type.weapon:
				item = ItemDict.RollWeapon(option)
			else:
				item = option

			CharacterChanges.AddtoInventory(item, int(loot_table[option].x))
			loot[item] = loot_table[option].x
			break

	return loot

func MiningLoot() -> Dictionary:
	var loot_table = mining_point_loot_table.loot_table
	var options = loot_table.keys()

	options.sort_custom(func(a, b):
		return loot_table[a].y < loot_table[b].y
	)

	var loot: Dictionary = {}

	for n in Globals.RNG_range(1, Globals.MINING_ROLLS):
		var rng = Globals.RNG()
		for option: StringName in options:
			if rng <= loot_table[option].y:
				CharacterChanges.AddtoInventory(option, int(loot_table[option].x))
				if loot.has(option):
					loot[option] += loot_table[option].x
				else:
					loot[option] = loot_table[option].x
				break

	return loot

func event_cell_id(tile: Vector2i) -> String:
	return "%d:%d" % [tile.x, tile.y]
