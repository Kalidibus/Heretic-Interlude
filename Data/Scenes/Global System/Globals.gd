extends Node

@onready var popup = preload("res://Scenes/Global System/SystemNotification.tscn")
@onready var choice_popup = preload("res://Scenes/Global System/SystemChoice.tscn")

var DEBUG_MODE :bool = true
var FIRST_BOOT :bool = true
var camera = null


const GRID_SIZE = 2
const PLAY_SPEED = 0.5 #lower is faster. Controls time between actions in combat
const WALK_SPEED = 0.3 #lower is faster. Controls speed of walking in dungeon
const ENCOUNTER_RATE = 80#2 #higher is more encounters
const FLEE_CHANCE = 90 #percent chance to escape on flee attempt. higher is easier to flee, max 100
const CHEST_SPAWN_RATE = 10 #percent chance for a chest to spawn in predefined locations.
const MINING_SPAWN_RATE = 10 #10 #percent chance for a mining point to spawn in predefined locations.
const MINING_ROLLS = 4 # number of times to roll on mining node.

const HPMP_STATMOD_MONSTERS = 5 # Higher means Monsters have more HP
const HPMP_STATMOD_PLAYERS = 5

const BASE_MISS_CHANCE = 10 #higher is fighters miss more often.
const ROLL_COUNT = 2 #the base number of times the enemy loot table is rolled on.
const BASE_INN_COST: float = 5
const XP_MODIFIER: float = 1  #0.5 #A higher number means XP is gained faster
const XP_LEVELLING_CURVE_MODIFIER: float = 1.2 #A higher number means XP required for each next level increases more drastically.
const STARTING_XP_NEEDED: int = 100
const BONUSXPMODIFIER: float = 0.2 # additional XP at the end of a mission. higher number is more bonus XP

var mappos
var maprotation

var queuedloot: Dictionary = {}
var queuedxp: int = 0

var missionloot: Dictionary = {}
var missionbonusxp: int = 0

var roster = {}
var party = {}
var inventory = {}

var player_state : StringName = &"TOWN"

func system_message(text):

	var message = popup.instantiate()
	message.set_text(text)
	var panel = message.get_node("%PopupPanel")
	
	#await get_tree().process_frame
	#panel.reset_size()
	await get_tree().process_frame
	panel.popup_centered()
	
	add_child(message)
	message.focusOK()
	await Signal(message, "confirmation")
	remove_child(message)

func system_message_no_button(text: String, timer: float):

	var message = popup.instantiate()
	message.set_text(text)
	var panel = message.get_node("%PopupPanel")
	
	#await get_tree().process_frame
	#panel.reset_size()
	await get_tree().process_frame
	panel.popup_centered()
	
	message.get_node("%Button").visible = false
	add_child(message)
	await get_tree().create_timer(timer).timeout
	message.queue_free()

func system_message_choice(text, selection1, selection2):

	var message = choice_popup.instantiate()
	message.set_text(text)
	message.set_buttons(selection1, selection2)
	
	var panel = message.get_node("%PopupPanel")
	
	#await get_tree().process_frame
	#panel.reset_size()
	await get_tree().process_frame
	panel.popup_centered()
	
	add_child(message)
	message.focusOK()
	await Signal(message, "confirmation")
	
	if message.choice == "left":
		remove_child(message)
		return("left")
	if message.choice == "right":
		remove_child(message)
		return("right")
	else:
		return("failure")

func RNG():
	var num = RandomNumberGenerator.new()
	num.randomize()
	var rng = num.randi_range(1, 100)
	return rng

func RNG_range(bottom_range, top_range):
	var num = RandomNumberGenerator.new()
	num.randomize()
	var rng = num.randi_range(bottom_range, top_range)
	return rng
