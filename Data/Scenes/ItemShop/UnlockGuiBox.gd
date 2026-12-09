extends MarginContainer
class_name BPUnlockNode
@onready var build_req_node = preload("res://Scenes/ItemShop/BuildRequirement.tscn")

var REQUIREMENT_MET: Color = Color("2b8753ff")
var REQUIREMENT_NOT_MET: Color = Color("832a1dff")

func fill_blueprint_requirements(item :ItemClass):
	var count:int = 0
	
	%blueprintname.text = item.item_name
	%Qty.text = "qty. " + str(PlayerData.inventory[item.item_id])
	%Description.text = item.description
	
	for requirement in item.requirements_to_build:
			var node = build_req_node.instantiate()
			node.get_node("%Name").text = ItemDict.items_by_id.get(requirement).item_name
			#node.get_node("%Current_Inv").add_theme_color_override("font_color", REQUIREMENT_NOT_MET)
			node.get_node("%Needed_Inv").add_theme_color_override("font_color", REQUIREMENT_NOT_MET)
			
			if PlayerData.inventory.has(requirement): 
				node.get_node("%Current_Inv").text = str(PlayerData.inventory[requirement])
				if PlayerData.inventory[requirement] >= item.requirements_to_build[requirement]:
					#node.get_node("%Current_Inv").add_theme_color_override("font_color", REQUIREMENT_MET)
					node.get_node("%Needed_Inv").add_theme_color_override("font_color", REQUIREMENT_MET)
			else: 
				node.get_node("%Current_Inv").text = "0"
			
			node.get_node("%Needed_Inv").text = str(item.requirements_to_build[requirement])
			
			if count <= 1:
				%RequirementsHolder1.add_child(node)
				count += 1
			else:
				%RequirementsHolder2.add_child(node)
