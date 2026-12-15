extends MarginContainer

@onready var cost_item: Label = %CostItem
@onready var cost_amount: Label = %CostAmount
@onready var unlock_material: StringName = &"c0005"

var char_id 
var job_id
var skill_tree
var party_sequence = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GetTree()
	cost_item.text = ItemDict.items_by_id.get(unlock_material).item_name
	cost_amount.text = str(PlayerData.GetInvItemQty(unlock_material))
	%BackButton.disabled = true
	if PlayerData.party_order.size() ==1: %ForwardButton.disabled = true

func GetTree():
	char_id = PlayerData.party_order[party_sequence]
	job_id = PlayerData.party[char_id]["job_id"]
	
	%CharName.text = "NAME: " + PlayerData.party[char_id]["name"]
	%CurrentClass.text = "CLASS: " + PlayerData.party[char_id]["job_name"]
	
	%OptionButton.select(int(job_id))

	for i in range(%OptionButton.item_count):
		%OptionButton.set_item_disabled(i, i != int(job_id))

	skill_tree = load(JobDict.JobSkillTree(job_id)) 
	%ScrollContainer.add_child(skill_tree.instantiate())
	FillTree()
	

func ClearTree():
	for n in %ScrollContainer.get_children():
		n.free()

	return

func FillTree():
	var count = 1
	var skill_tree_node = %ScrollContainer/SkillTree
	
	for skill_id: StringName in SkillDict.skills_by_id:
		var skill = SkillDict.skills_by_id.get(skill_id)
		
		if skill.skill_book != JobDict.GetSkillBook(job_id): continue #skip if it doesn't fit this skill book.
		var node = skill_tree_node.get_node_or_null("%Skill" + str(count))
		if node == null:
			break #not enough nodes.
		
		node.GetSkillInfo(skill)
		node.RefreshInfo()
		count += 1
	skill_tree_node.get_node("%Skill1").grab_focus()


func UpdateCount():
	cost_amount.text = str(PlayerData.GetInvItemQty(unlock_material))


func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Guild/CharacterCreate.tscn")
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://Scenes/Guild/CharacterCreate.tscn")

func _on_back_button_pressed() -> void:
	%ForwardButton.disabled = false
	await ClearTree()
	party_sequence -= 1
	GetTree()
	if party_sequence == 0: %BackButton.disabled = true

	
func _on_forward_button_button_up() -> void:
	var size = PlayerData.party_order.size() -1
	if party_sequence < size:
		
		%BackButton.disabled = false

		await ClearTree()
		party_sequence += 1
		GetTree()
		if party_sequence == size: %ForwardButton.disabled = true
