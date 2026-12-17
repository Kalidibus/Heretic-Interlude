extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


#Return an Array of monster_id stringnames for the Combatnode to sort out.
func Encounters() -> Array:
	var rng = Globals.RNG_range(1, 6)
	var spawn = []
	
	var mon1 = &"mon-pylon"
	var mon2 = &"mon-brainrot"
	var mon3 = &"mon-misalignment"
	var mon4 = &"mon-distrust"
	var mon5 = &"mon-fundament"
	rng = 2
	match rng:
		1: for i in range(2): 
			spawn.append(mon1)
		2: for i in range(2):
			spawn.append(mon2)
		3: 
			spawn.append(mon1)
			spawn.append(mon2)
			spawn.append(mon5)
		4:
			spawn.append(mon2)
			spawn.append(mon1)
			spawn.append(mon2)
		5:
			spawn.append(mon1)
			spawn.append(mon3)
			spawn.append(mon1)
		6:
			spawn.append(mon5)
			spawn.append(mon4)
			spawn.append(mon5)
			
	return spawn
