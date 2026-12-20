extends Node3D

const Cells = preload("res://Scenes/Dungeon/Cell Types/Cell.tscn")
const Pillar = preload("res://Scenes/Dungeon/Cell Types/Pillar.tscn")
const Chest = preload("res://Scenes/Dungeon/Cell Types/Chest.tscn")
const Mining = preload("res://Scenes/Dungeon/Cell Types/MiningPointCell.tscn")
const Entrance = preload("res://Scenes/Dungeon/Cell Types/EntranceCell.tscn")

@export var Map: PackedScene

var cells = []

var mapobj_default = "TileData#36037461163"
var mapobj_pillar = Vector2i(0, 3)
var mapobj_chest = Vector2i(1, 3)
var mapobj_mining = Vector2i(1, 0)
var mapobj_entrance = Vector2i(2, 0)

func _ready():
	Globals.player_state = &"DUNGEON"
	SetEnvironment() 
	generate_map()
	
	if Globals.mappos != null:
		$Player.position = Globals.mappos
		$Player.rotation = Globals.maprotation
	
	FillQuestGUI()


func SetEnvironment() -> void:
		match QuestManager.current_zone:
			QuestManager.zones.ARID1:
				%WorldEnvironment.environment = load("res://Scenes/Dungeon/ARIDenvironment.tres")
			QuestManager.zones.DEPTHS1:
				%WorldEnvironment.environment = load("res://Scenes/Dungeon/DEPTHSenvironment.tres")
			_:
				pass 

func generate_map():
	Map = load("res://Scenes/Dungeon/Map.tscn")
	if not Map is PackedScene: return
	var maps = Map.instantiate()
	var zone_name := str("%"+QuestManager.zones.find_key(QuestManager.current_zone))
	var tileMap = maps.get_node(NodePath(zone_name))
	var used_tiles = tileMap.get_used_cells()
	
	#map.free() # We don't need it now that we have the tile data
	for tile in used_tiles:
		var cell
		var atlas_coords = tileMap.get_cell_atlas_coords(tile)
		
		if atlas_coords == mapobj_pillar:
			cell = Pillar.instantiate()
			
		elif atlas_coords == mapobj_mining:
			var id = QuestManager.event_cell_id(tile)
			
			#already checked and it wasn't spawned or was opened already
			if QuestManager.no_event.has(id):
				cell = Cells.instantiate()
				cell.event_id = id
			#spawned but not yet opened
			elif QuestManager.event_cell.has(id):
				cell = Mining.instantiate()
				cell.event_id = id
			#haven't checked yet - time to see if a chest spawns.
			elif Globals.RNG() > Globals.MINING_SPAWN_RATE: 
				cell = Cells.instantiate()
				cell.event_id = id
				QuestManager.no_event[id] = true
			else:
				cell = Mining.instantiate()
				cell.event_id = id
				QuestManager.event_cell[id] = true
			
		elif atlas_coords == mapobj_entrance:
			cell = Entrance.instantiate()
			
		elif atlas_coords == mapobj_chest:
			var id = QuestManager.event_cell_id(tile)
			
			#already checked and it wasn't spawned or was opened already
			if QuestManager.no_event.has(id):
				cell = Cells.instantiate()
				cell.event_id = id
			#spawned but not yet opened
			elif QuestManager.event_cell.has(id):
				cell = Chest.instantiate()
				cell.event_id = id
			#haven't checked yet - time to see if a chest spawns.
			elif Globals.RNG() > Globals.CHEST_SPAWN_RATE: 
				cell = Cells.instantiate()
				cell.event_id = id
				QuestManager.no_event[id] = true
			else:
				cell = Chest.instantiate()
				cell.event_id = id
				QuestManager.event_cell[id] = true
		
		else:
			cell = Cells.instantiate()
		
		add_child(cell)
		cell.position = Vector3(tile.x*Globals.GRID_SIZE, 0, tile.y*Globals.GRID_SIZE)
		cells.append(cell)
	for cell in cells:
		cell.update_faces(used_tiles)


func FillQuestGUI():
	var quest = QuestManager.ReturnQuestInfo()
	%QuestTitle.text = quest[QuestManager.quest.TITLE]
	%QuestDesc.text = quest[QuestManager.quest.DESC]
	if QuestManager.active_quest == QuestManager.quest_type.COMPLETE: %QuestProgress.visible = false
	else: 
		%QuestProgress.visible = true
		%QuestProgress.text = str(QuestManager.quest_progress) + QuestManager.ReturnQuestInfo()[QuestManager.quest.NEEDED_TEXT]

func get_cell_at_world_position(world_position: Vector3) -> Node3D:
	var player_xz := Vector2(world_position.x, world_position.z)

	for cell in cells:
		var cell_xz := Vector2(cell.global_position.x, cell.global_position.z)
		if cell_xz.distance_to(player_xz) < 0.1:
			return cell

	return null
