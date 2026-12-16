extends Button
class_name SkillUpgradeButton

var current_level = 0
var max_level = 5
@onready var cost_item = &"c0005"
var cost_amount = 1
var skill_id
var char_id
var parent_required_level = 1

@onready var skill_tree_menu: MarginContainer = $"/root/SkillTreeMenu"
@onready var cost_amount_label: Label = %CostAmount
@onready var cost_item_label: Label = %CostItem

@onready var panel: Panel = $Panel
@onready var skill_level_label: Label = %SkillLevelLabel
@onready var max_level_label: Label = %MaxLevelLabel
@onready var skill_name_label: Label = %SkillNameLabel
@onready var skill_desc_label: Label = %SkillDescLabel
@onready var line_2d: Line2D = $Line2D
@export var linked_colour: Color = Color(0.655, 0.129, 0.129)
@export var UNLOCKED_NODE_COLOUR: Color = Color("00aef3")
@export var GREYED_OUT_COLOUR: Color = Color(0.158, 0.158, 0.158, 1.0)
func _ready():
	if get_parent() is SkillUpgradeButton:
		line_2d.add_point(Vector2(0,0))
		
		var	parent_relative_position = get_parent().global_position - global_position
		line_2d.add_point(parent_relative_position)


func RefreshInfo():
	if current_level > 0: panel.show_behind_parent = true
	skill_level_label.text = str(current_level)
	max_level_label.text = str(max_level)
	cost_amount_label.text = str(cost_amount)
	cost_item_label.text = ItemDict.items_by_id.get(cost_item).item_name
	CheckParentLevel()
	

func _on_pressed() -> void:
	if not PlayerData.inventory.has(cost_item) or not PlayerData.inventory[cost_item] >= cost_amount: 
		Globals.system_message("not enough " + ItemDict.items_by_id.get(cost_item).item_name)
	else:
		if current_level < max_level:
			CharacterChanges.RemovefromInventory(cost_item, cost_amount)
			skill_tree_menu.UpdateCount()
			current_level += 1
		
			skill_level_label.text = str(current_level)
			CharacterChanges.LearnSkill(PlayerData.party[char_id], skill_id)
			
			UnlockNodes()
			%Panel.modulate = UNLOCKED_NODE_COLOUR


func GetSkillInfo(skill :SkillClass):
	self.visible = true
	skill_id = skill.skill_id #this is saved to the button so when you click it it knows what skill you're learning.
	char_id = skill_tree_menu.char_id

	skill_name_label.text = skill.skill_name
	skill_desc_label.text = skill.skill_description

	if PlayerData.party[char_id]["skill_levels"].has(skill_id):
		current_level = PlayerData.party[char_id]["skill_levels"][skill_id]
		skill_level_label.text = str(PlayerData.party[char_id]["skill_levels"][skill_id])
		%Panel.modulate = UNLOCKED_NODE_COLOUR
	max_level_label.text = str(skill.skill_max_level)

	max_level = skill.skill_max_level
	#if current_level = max_level #add something here to disable the button but make it visually different from skills not yet unlocked.
	if current_level > 0: panel.show_behind_parent = true
	


func CheckParentLevel():
	if get_parent() is SkillUpgradeButton:
		var parent = get_parent()
		if parent.current_level >= parent_required_level:
			disabled = false
			if current_level > 0:
				line_2d.default_color = linked_colour
			%Panel.modulate = Color.WHITE
		else:
			%Panel.modulate = GREYED_OUT_COLOUR

func UnlockNodes():
	panel.show_behind_parent = true
	line_2d.default_color = linked_colour
			
	var skills = get_children()

	for skill in skills:
		if skill is SkillUpgradeButton and current_level >= parent_required_level:
			skill.disabled = false
			skill.get_node("%Panel").modulate = Color.WHITE
