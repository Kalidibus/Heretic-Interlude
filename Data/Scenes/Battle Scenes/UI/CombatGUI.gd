extends MarginContainer
class_name CGUI

const VERTICAL_OFFSET_DAMPENER: float = 0.2 #lower number is less camera movement when targetting
const HORIZONTAL_OFFSET_DAMPENER: float = 0.5 #lower number is less camera movement when targetting
const BACK_ROW_TARGETOR_ADJUSTMENT: float = -100
const camera_target_zoom_amount = Vector2(1.05, 1.05) #lower number is less zoom effect when targetting
const CAMERA_MOVE_SPEED = 0.3 #lower is faster

enum states {PLAYER_SELECTION = 0, ENEMY_SELECTION = 1, TARGETTING_ALLY = 2, TARGETTING_ENEMY = 3, PLAYING_TURN = 4, START = 5}

var state : states = states.START
var selector_tween: Tween
var selector_generation := 0

# Get blocks ready to be generated for the UI
@onready var enemylabels = preload("res://Scenes/Battle Scenes/UI/EnemyLabel.tscn")
@onready var partylabels = preload("res://Scenes/Battle Scenes/UI/PlayerBlock.tscn")
@onready var statusicon = preload("res://Scenes/Battle Scenes/UI/StatusIcon.tscn")
@onready var secondmenu = %SecondMenu
@onready var Combat = $/root/Combat

@export var normal_colour: Color
@export var damage_colour: Color
@export var dead_colour: Color

var lastpushed = "Attack"
var lastfocused : Node = null
var readied_action : SkillActions = null
var camera_target : int
var camera_original_pos
var camera_original_zoom
var target_outline_colour  = Color(1.0, 0.1, 0.1, 0.5)
var target_ally_outline_colour  = Color(0.0, 0.628, 0.792, 1.0)

signal children_deleted
signal turn_selected

func _ready() -> void:
	camera_original_pos = %Camera2D.offset
	camera_original_zoom = %Camera2D.zoom

func _process(_delta):
	if state == states.TARGETTING_ENEMY or state == states.TARGETTING_ALLY:
		if Input.is_action_just_pressed("ui_right"):
			TargettoRight()
		elif Input.is_action_just_pressed("ui_left"):
			TargettoLeft()
		elif Input.is_action_just_pressed("ui_accept"):
			ConfirmTarget()
		elif Input.is_action_just_pressed("ui_cancel"):
			CancelTargeting()
	else:
		if Input.is_action_just_pressed("ui_cancel"):
			ClearSecondMenu()
			get_node("%Menu/" + lastpushed).grab_focus()

func StartTargetingEnemy(function : SkillActions):
	state = states.TARGETTING_ENEMY
	StartTargeting(function)

func StartTargetingAlly(function : SkillActions):
	state = states.TARGETTING_ALLY
	StartTargeting(function)
	
func StartTargeting(function : SkillActions):
	lastfocused = get_viewport().gui_get_focus_owner()
	
	for n in %Menu.get_children():
		n.disabled = true
		n.release_focus()
	%SecondMenu.visible = false
			
	camera_target = 0
	readied_action = function
	var target :Node = ReturnTarget()
	
	MoveCamera(target)
	
func TargettoLeft():
	if camera_target <= 0:
		return

	if state == states.TARGETTING_ENEMY:
		var index = camera_target - 1
		while index >= 0:
			var enemy = %Enemies.get_child(index)
			if not enemy.dead:
				camera_target = index
				MoveCamera(enemy)
				return
			index -= 1
		return # No living enemy to the left.

	if state == states.TARGETTING_ALLY:
		camera_target -= 1
		MoveCamera(%Party.get_child(camera_target))

func TargettoRight():
	if state == states.TARGETTING_ENEMY:
		var index = camera_target + 1
		while index < %Enemies.get_child_count():
			var enemy = %Enemies.get_child(index)
			if not enemy.dead:
				camera_target = index
				MoveCamera(enemy)
				return
			index += 1
		return # No living enemy to the right.

	if state == states.TARGETTING_ALLY:
		if camera_target < %Party.get_child_count() - 1:
			camera_target += 1
			MoveCamera(%Party.get_child(camera_target))

func CancelTargeting():
	state = states.START
	
	for n in %Menu.get_children():
		n.disabled = false
		lastfocused.grab_focus()
	
	RestoreCamera()

func ConfirmTarget():

	var active_character = Combat.active_character

	for n in %Menu.get_children():
		n.disabled = false
		lastfocused.grab_focus()

	if state == states.TARGETTING_ENEMY:
		QueueAction(active_character, readied_action, %Enemies.get_child(camera_target))
	elif state == states.TARGETTING_ALLY:
		QueueAction(active_character, readied_action, %Party.get_child(camera_target))

	state = states.START
	RestoreCamera()
	
func ReturnTarget() -> Node:
	if state == states.TARGETTING_ENEMY:
		if %Enemies.get_child(camera_target).dead == true:
			TargettoRight()
		return %Enemies.get_child(camera_target)
	elif state == states.TARGETTING_ALLY:
		return %Party.get_child(camera_target)
	else:
		return null

func MoveCamera(target: Entity):

	var target_sprite = target.combatlabel.get_node("Sprite2D")
	var camera: Camera2D = Globals.camera
	var focus_point: Vector2 = target_sprite.global_position
	var delta_from_original = focus_point - camera_original_pos
	var target_offset = camera_original_pos + Vector2(
		delta_from_original.x * HORIZONTAL_OFFSET_DAMPENER,
		delta_from_original.y * VERTICAL_OFFSET_DAMPENER
	)
	var tween := create_tween().set_parallel(true)
	if state == states.TARGETTING_ENEMY:
		tween.tween_property(camera, "offset", target_offset, CAMERA_MOVE_SPEED)
		tween.tween_property(camera, "zoom", camera_target_zoom_amount, CAMERA_MOVE_SPEED)
	
	#Add a red highlight when enemy selected
	for n in %Enemies.get_children():
		if n != target:
			n.combatlabel.get_node("Sprite2D").material.set_shader_parameter("outline_color", Color(0,0,0,0))
		else:
			target_sprite.material.set_shader_parameter("outline_color", target_outline_colour)
	#Add a blue highlight when ally selected
	for n in %Party.get_children():
		if n != target:
			n.combatlabel.get_node("Sprite2D").material.set_shader_parameter("outline_color", Color(0,0,0,0))
		else:
			target_sprite.material.set_shader_parameter("outline_color", target_ally_outline_colour)

func RestoreCamera():
	var camera: Camera2D = Globals.camera
	%Targetor.visible = false
	%SecondMenu.visible = true
	for n in %Enemies.get_children():
		n.combatlabel.get_node("Sprite2D").material.set_shader_parameter("outline_color", Color(0,0,0,0))
	for n in %Party.get_children():
		n.combatlabel.get_node("Sprite2D").material.set_shader_parameter("outline_color", Color(0,0,0,0))
		
	var tween := create_tween().set_parallel(true)
	tween.tween_property(camera, "offset", camera_original_pos, CAMERA_MOVE_SPEED)
	tween.tween_property(camera, "zoom", camera_original_zoom, CAMERA_MOVE_SPEED)

func CreatePartyLabels(party):
	ClearSecondMenu()
	
	#Create party labels from party dictionary
	for n in PlayerData.party_order:
		var pbox = partylabels.instantiate()
		var guy = party[n]
		var stat = guy["stats"]
		
		#Tie the label node and party member together for UI updates. 
		guy["combatlabel"] = pbox
		#Update Stats on the Label
		pbox.SetStats(guy["name"], stat[Entity.stat.HP], stat[Entity.stat.MP], stat[Entity.stat.MAXHP], stat[Entity.stat.MAXMP])

		#Set the Label Image
		var image = pbox.get_node("%CharacterArt")
		var jobid_newstyle = JobDict.JobTranslate(party[n]["job_id"])
		print(image)
		image.texture = JobDict.jobs_by_id.get(jobid_newstyle).job_splash_image
		image.offset_transform_position = JobDict.jobs_by_id.get(jobid_newstyle).battle_splash_position
		image.offset_transform_scale = JobDict.jobs_by_id.get(jobid_newstyle).battle_splash_scale
		
		%PlayerGUI.add_child(pbox)
		#Confirm label placement is correct based on Row setting.
		if party[n]["row"] == Entity.row_line.FRONT:
			pbox.SwitchRows(party[n]["row"])
		pbox.charid = n

func CreateEnemyLabel(enemy_node:Monster):
	#Create enemy labels from enemy dictionary
	var monid = enemy_node.charid
	var ebox = enemylabels.instantiate()
	var monname = enemy_node.charname
	var hp = enemy_node.stats[Entity.stat.MAXHP]
	var mp = enemy_node.stats[Entity.stat.MAXMP]
	var hpmax = enemy_node.stats[Entity.stat.MAXHP]
	var mpmax = enemy_node.stats[Entity.stat.MAXMP]
	var image = EnemyDict.GetImage(monid)
	var row = EnemyDict.GetRow(monid)
	enemy_node["combatlabel"] = ebox
	Combat.get_node("%EnemyGUI").add_child(ebox)
	await ebox.SetStats(monname, hp, mp, hpmax, mpmax, row, image, enemy_node.monsterfile)
	return ebox

func UpdateStats(target, HP, MP):
	if not target.enemy: target.combatlabel.UpdateStats(HP, MP)
	var tween = create_tween()	
	tween.tween_property(target.combatlabel, "animated_HP", HP, 0.4)
	if not target.enemy: tween.tween_property(target.combatlabel, "animated_MP", MP, 0.4)


func BattleLog(string):
	var label = Label.new()
	label.text = "‣ " + string
	label.add_theme_color_override("font_color", Color("#9d824a"))
	label.autowrap_mode = TextServer.AUTOWRAP_WORD
	label.custom_minimum_size = Vector2(550, 0)
	%BattleLog.add_child(label)


func _on_Skills_pressed():
	lastpushed = &"Skills"
	ClearSecondMenu()
	
	for skill in PlayerData.KnownSkills(Combat.active_character.charid):
		if skill.skill_type == SkillClass.type.PASSIVE : pass
		else:
			var skillnode = load("res://Scenes/Battle Scenes/UI/SkillNode.tscn").instantiate()
			secondmenu.add_child(skillnode)
			skillnode.SetSkill(skill)
			skillnode.get_child(0).tooltip_text = skill.skill_description
						
			var skill_action : SkillActions = SkillDict.skill_actions_by_id.get(skill.skill_action)
			skill_action.skillowner = Combat.active_character
			skill_action.CombatGUI = self
			skill_action.Combat = %Combat
			
			skillnode.get_child(0).pressed.connect(skill_action.queue.bind())
	
	var label = Label.new()
	label.text = "SKILLS"
	secondmenu.add_child(label)
	secondmenu.move_child(label, 0)
	if secondmenu.get_child_count() > 1: secondmenu.get_child(1).button.grab_focus()

func _on_Items_pressed():
	lastpushed = "Items"
	ClearSecondMenu()
	var emptycheck: int = 0
	
	if PlayerData.inventory.is_empty(): 
		BattleLog("No Items")
		return
	for item_id :StringName in PlayerData.inventory:
		var item : ItemClass = ItemDict.items_by_id.get(item_id)

		#skip if non-combat item
		if item.can_be_used != ItemClass.uses.everywhere and item.can_be_used != ItemClass.uses.combat_only:
			continue
		
		var item_skill: SkillClass = item.effect_on_use
		var item_skill_action: SkillActions = SkillDict.skill_actions_by_id.get(item_skill.skill_action)
		var itemnode = load("res://Scenes/Battle Scenes/UI/ItemNode.tscn").instantiate()
		secondmenu.add_child(itemnode)
		itemnode.SetSkill(item)
		item_skill_action.CombatGUI = %CombatGUI
		itemnode.get_child(0).pressed.connect(item_skill_action.queue.bind()) 
		emptycheck += 1
	
		var label = Label.new()
		label.text = "ITEMS"
		secondmenu.add_child(label)
		secondmenu.move_child(label, 0)
		secondmenu.get_child(1).get_child(0).grab_focus()
		
	if emptycheck == 0:
		BattleLog("No Items")

#when the defend button is pressed, active character will get 50% extra DEF. 
func _on_Defend_pressed(): 
	ClearSecondMenu()
	emit_signal("menuhide")
	var action: SkillActions = SkillDict.skill_actions_by_id.get(&"DEFEND")
	action.Combat = Combat
	action.CombatGUI = self
	QueueAction(Combat.active_character, action)

func ClearSecondMenu():
	delete_children(secondmenu)

func delete_children(node):
	for n in node.get_children():
		node.remove_child(n)
		n.queue_free()
	emit_signal("children_deleted")

func _on_Attack_pressed():
	lastpushed = "Attack"
	ClearSecondMenu()
	readied_action = SkillDict.skill_actions_by_id.get(&"ATTACK")
	readied_action.CombatGUI = self
	readied_action.Combat = Combat
	StartTargetingEnemy(readied_action)
	
func _on_Switch_pressed(): #needs to be fixed for new card style config
	var active_character = Combat.active_character
	active_character.SwitchRows()
	active_character.combatlabel.SwitchRows(active_character.row)
	Selector(active_character.combatlabel.get_node("%Sprite2D").global_position)

func SetCharaSplash(jobid):
	
	await get_tree().create_timer(0.2).timeout
	var new_jobid = JobDict.JobTranslate(jobid)
	$CharaSplash.set_texture(JobDict.JobSplash(new_jobid))
	create_tween().tween_property($CharaSplash, "position", JobDict.JobSplashPOS(jobid), 0.2)
	$CharaSplash.visible = true

func ClearCharaSplash():
	create_tween().tween_property($CharaSplash, "position", Vector2(3596, 511), 0.2)
	await get_tree().create_timer(0.2).timeout
	$CharaSplash.visible = false

func AttackFocus():
	%Attack.grab_focus()

func TakeDamageGUI(target):
	if target.enemy == false:
		Globals.camera.shake(160)
	
	var count = 2
	while count > 0:
		if is_instance_valid(target):
			target["combatlabel"].set_modulate(damage_colour)
			await get_tree().create_timer(0.1).timeout
		if is_instance_valid(target):
			target["combatlabel"].set_modulate(normal_colour)
			await get_tree().create_timer(0.1).timeout
		count -= 1
	if target.stats[Entity.stat.HP] == 0: DeadLabel(target)
	
	
func StatusLabels(target):
	var count = 0
	var statuscount
	var statuscontainer = target.combatlabel.get_node("%StatusContainer")

	delete_children(statuscontainer)
	
	for n in target.status:
		match n:
			Entity.status_effects.BURN: statuscount = target.burncount
			Entity.status_effects.POISON: statuscount = target.poisoncount
			Entity.status_effects.MARKED: statuscount = target.markedcount
			Entity.status_effects.SEAL: statuscount = target.sealcount
			Entity.status_effects.BLIND: statuscount = target.blindcount
			Entity.status_effects.REGEN: statuscount = target.regencount
			_: statuscount = 1
		
		statuscontainer.add_child(statusicon.instantiate())
		statuscontainer.get_child(count).SetStatus(n, statuscount)
		count +=1

func QueueAction(active_character: Entity, action_string: SkillActions, target = null):
	ClearSecondMenu()

	var action = ActionforQueue.new()
	action.owner = active_character
	action.action = action_string
	action.target = target
	
	if action_string.defending == true:
		action.speed = 9999
	elif action_string.firststrike == true:
		action.speed = 9998
	else:
		active_character.stats[Entity.stat.SPD]

	%ActionQueue.queuedactions.append(action)
	emit_signal("turn_selected")

func _move_selector_to(target: Vector2) -> void:
	if selector_tween and selector_tween.is_running():
		selector_tween.kill()
	selector_tween = create_tween()
	selector_tween.tween_property(%Selector, "position", target, 0.8)


func Selector(pos: Vector2) -> void:
	selector_generation += 1
	var generation = selector_generation
	var ac = Combat.active_character

	if selector_tween and selector_tween.is_running():
		selector_tween.kill()

	var offset = pos + Vector2(140, -100)
	if ac.row == Entity.row_line.BACK:
		offset = pos + Vector2(140, -50)

	%Selector.visible = true
	%Selector.position = offset

	while generation == selector_generation and ac == Combat.active_character:
		_move_selector_to(offset + Vector2(0, -20))
		await get_tree().create_timer(0.5).timeout


		if generation != selector_generation or ac != Combat.active_character:
			break

		_move_selector_to(offset)
		await get_tree().create_timer(0.5).timeout

func DeadLabel(target):
	target["combatlabel"].set_modulate(dead_colour)
func ReviveLabel(target):
	target["combatlabel"].set_modulate(normal_colour)
