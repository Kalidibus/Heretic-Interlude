extends Node3D

const Cells = preload("res://Scenes/Dungeon/Cell.tscn")
const Pillar = preload("res://Scenes/Dungeon/Pillar.tscn")
const Chest = preload("res://Scenes/Dungeon/Chest.tscn")

@export var Map: PackedScene

var cells = []

var mapobj_default = "TileData#36037461163"
var mapobj_pillar = Vector2i(0, 3)
var mapobj_chest = Vector2i(1, 3)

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
	print(zone_name)
	var tileMap = maps.get_node(NodePath(zone_name))
	print(tileMap)
	var used_tiles = tileMap.get_used_cells()
	
	#map.free() # We don't need it now that we have the tile data
	for tile in used_tiles:
		var cell
		
		if tileMap.get_cell_atlas_coords(tile) == mapobj_pillar:
			cell = Pillar.instantiate()
		elif tileMap.get_cell_atlas_coords(tile) == mapobj_chest:
			cell = Chest.instantiate()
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
