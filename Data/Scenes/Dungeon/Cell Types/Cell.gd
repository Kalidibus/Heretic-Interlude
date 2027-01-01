extends Node3D
class_name Cells

var has_chest: bool = false
var has_mining_point: bool = false
var has_exit: bool = false
var event_id: String
var has_pillar: bool = false

@onready var topFace: = $TopFace
@onready var northFace: = $NorthFace
@onready var eastFace: = $EastFace
@onready var southFace: = $SouthFace
@onready var westFace: = $WestFace
@onready var bottomFace: = $BottomFace


func _ready() -> void:
	if get_node_or_null("%Chest") != null:
		has_chest = true
	if get_node_or_null("%MiningPoint") != null:
		has_mining_point = true
	if get_node_or_null("%StairsUP") != null:
		has_exit = true
	if get_node_or_null("%Pillar") != null:
		has_pillar = true
		
func update_faces(cell_list) -> void:
	var my_grid_position = Vector2i(position.x/Globals.GRID_SIZE, position.z/2)
	if cell_list.has(my_grid_position + Vector2i.RIGHT):
		eastFace.queue_free()
	if cell_list.has(my_grid_position + Vector2i.LEFT):
		westFace.queue_free()
	if cell_list.has(my_grid_position + Vector2i.DOWN):
		southFace.queue_free()
	if cell_list.has(my_grid_position + Vector2i.UP):
		northFace.queue_free()
	return

func on_player_approach() -> bool:
	if has_mining_point:
		var loot :Dictionary = QuestManager.MiningLoot()
		var lines := PackedStringArray()
		

		for item_id in loot:
			var item = ItemDict.items_by_id.get(item_id)
			var qty = int(loot[item_id])
			lines.append("%s (%s)" % [item.item_name, qty])
			
			if Globals.missionloot.has(item_id):
				Globals.missionloot[item_id] += loot[item_id]
			else:
				Globals.missionloot[item_id] = loot[item_id]
			
		Globals.system_message("Items Acquired:\n" + "\n".join(lines))
		QuestManager.no_event[event_id] = true
		has_mining_point = false
		%MiningPoint.queue_free()
		return true
	if has_exit:
		if QuestManager.active_quest != QuestManager.quest_type.COMPLETE:
			var choice = await Globals.system_message_choice("Abort current Mission and depart? \nYou will keep any rewards you have gained so far, but will Forfeit Quest Completion bonus rewards", "Depart", "Cancel")
			if choice == "left":
				get_tree().change_scene_to_file("res://Scenes/Start.tscn")
			else: 
				pass
		else:
			var choice = await Globals.system_message_choice("Conclude Mission and depart?", "Depart", "Cancel")
			if choice == "left":
				get_tree().change_scene_to_file("res://Scenes/End of Combat/EndOfCombat.tscn")
			else: 
				pass
		return true 
	if has_pillar:
		return true
	return false
func on_player_entered() -> bool: #include other logic here like gathering points, npcs, events, exits etc
	if has_chest:
		var loot :Dictionary = QuestManager.ChestLoot()
		var lines := PackedStringArray()

		for item in loot:
			var qty = int(loot[item])
			if item is Weapon:
				lines.append("%s (%s)" % [item.item_name, qty])
			else:
				lines.append("%s (%s)" % [ItemDict.items_by_id.get(item).item_name, qty])

			
			
			if Globals.missionloot.has(item):
				Globals.missionloot[item] += loot[item]
			else:
				Globals.missionloot[item] = loot[item]
			
		Globals.system_message("Items Acquired:\n" + "\n".join(lines))
		QuestManager.no_event[event_id] = true
		has_chest = false
		%Chest.queue_free()
		return true

	return false
