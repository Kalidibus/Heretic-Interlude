extends Resource
class_name LootTable

@export var loot_table_id: StringName = &"loottable-"
#Vector.y is qty and Vector.x is percentage chance for that drop.
@export var loot_table: Dictionary[StringName, Vector2] 
