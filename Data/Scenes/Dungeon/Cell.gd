extends Node3D
class_name Cells

var has_chest: bool = false
var chest_id: String

@onready var topFace: = $TopFace
@onready var northFace: = $NorthFace
@onready var eastFace: = $EastFace
@onready var southFace: = $SouthFace
@onready var westFace: = $WestFace
@onready var bottomFace: = $BottomFace

func _ready() -> void:
	if get_node_or_null("%Chest") != null:
		has_chest = true
		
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


func on_player_entered() -> bool: #include other logic here like gathering points, npcs, events, exits etc
	if has_chest:
		var loot :Dictionary = QuestManager.ChestLoot()
		var lines := PackedStringArray()

		for item_id in loot:
			var item = ItemDict.items_by_id.get(item_id)
			var qty = int(loot[item_id])
			lines.append("%s (%s)" % [item.item_name, qty])
			CharacterChanges.AddtoInventory(item_id, qty)
			
			if Globals.missionloot.has(item_id):
				Globals.missionloot[item_id] += loot[item_id]
			else:
				Globals.missionloot[item_id] = loot[item_id]
			
		Globals.system_message("Items Acquired:\n" + "\n".join(lines))
		QuestManager.no_spawned_chests[chest_id] = true
		has_chest = false
		%Chest.queue_free()
		return true
	return false
