extends Control

const ALLYHIGHLIGHT = preload("res://Shaders/AllyHighlight.gdshader")

var charid

var baseMaxHP
var baseMaxMP
var firstpos = false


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
	return
	
	if row == Entity.row_line.FRONT:
		%Vanguardlabel.visible = true
		%Readguardlabel.visible = false
		if firstpos != true: 
			%Sprite2D.position = Vector2(0,-150)
			firstpos = true
		else:
			%Sprite2D.position = %Sprite2D.position + Vector2(0,-50)
	elif row == Entity.row_line.BACK:
		%Vanguardlabel.visible = false
		%Readguardlabel.visible = true
		if firstpos != true: 
			%Sprite2D.position = Vector2(0,-100)
			firstpos = true
		else:
			%Sprite2D.position = %Sprite2D.position + Vector2(0,+50)
