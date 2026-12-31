class_name Weapon
extends RefCounted

var item_id : StringName
var item_name : String
var weapontype: ItemClass.subtype
var stats : Array[Entity.stat] = []
var item_slot: ItemClass.slot = ItemClass.slot.main_hand
