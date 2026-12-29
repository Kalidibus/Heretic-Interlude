extends Control

const ALLYHIGHLIGHT = preload("res://Shaders/AllyHighlight.gdshader")

var charid

var baseMaxHP
var baseMaxMP
var firstround = true


var animated_HP = 0
var animated_MP = 0

func _ready():
	pass

func _process(delta):
	%HPBar.value = animated_HP
	%MPBar.value = animated_MP
	
func SetStats(name, HP,MP,MaxHP,MaxMP):
	%Name.text = name
	%HP.text = "HP: " + str(HP) + "/" + str(MaxHP)
	%MP.text = "MP: " + str(MP) + "/" + str(MaxMP)
	%HPBar.max_value = MaxHP
	%HPBar.value = HP
	%MPBar.max_value = MaxMP
	%MPBar.value = MP
	
	animated_HP = HP
	animated_MP = MP
	
	baseMaxHP = MaxHP
	baseMaxMP = MaxMP
	
	var material := ShaderMaterial.new()
	material.shader = ALLYHIGHLIGHT
	%Sprite2D.material = material
	
func UpdateStats(HP, MP):
	%HP.text = "HP: " + str(HP) + "/" + str(baseMaxHP)
	%MP.text = "MP: " + str(MP) + "/" + str(baseMaxMP)

func SwitchRows(row):
	if row == Entity.row_line.FRONT:
		offset_transform_position = Vector2(0,-50)
		%VANLabel.visible = true
		%REARLabel.visible = false
	elif row == Entity.row_line.BACK:
		offset_transform_position = Vector2(0,0)
		%VANLabel.visible = false
		%REARLabel.visible = true
