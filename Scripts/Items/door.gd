# DOOR
# A locked door that needs a key. Once unlocked, it teleports the player
# to its linked (connected) door. Both doors unlock together..
extends Area2D

# Which key opens this door
@export var required_key_id: String = "red_key"
# The door on the other side (set in the editor)
@export var connected_door: Area2D

var is_open = false                 # true after the door is unlocked
var locked_message_active = false   # prevents spamming the "locked" message

@onready var door_sprite = $Sprite2D
@onready var locked_label = $LockedLabel   # "door is locked" text

# Placement Sound
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	# Hide the locked message at start
	locked_label.hide()


# Called when the player interacts with the door
func interact(player: Node2D) -> void:

	# Already unlocked -> just teleport
	if is_open:
		teleport_player(player)
		return

	# Player has the key -> use it, unlock, teleport
	if player.has_key(required_key_id):
		player.remove_inventory_item(required_key_id)
		
		#Play pickup sound
		pickup_sound.play()
		unlock_door()
		teleport_player(player)
	else:
		# No key -> show "locked" message
		show_locked_message()


# Opens this door and the connected one
func unlock_door() -> void:
	is_open = true
	locked_label.hide()

	# Ξεκλείδωμα και της συνδεδεμένης πόρτας
	# (Also unlock the connected door)
	if connected_door != null:
		connected_door.is_open = true
		connected_door.locked_label.hide()


# Moves the player to the connected door's EntryPosition
func teleport_player(player: Node2D) -> void:

	if connected_door == null:
		print("No connected door assigned!")
		return

	var destination = connected_door.get_node("EntryPosition")

	player.global_position = destination.global_position

	print("Player used connected door!")


# Shows the "locked" label for 2 seconds
func show_locked_message() -> void:
	if locked_message_active:
		return

	locked_message_active = true
	locked_label.show()

	# Wait 2 seconds
	await get_tree().create_timer(2.0).timeout

	locked_label.hide()
	locked_message_active = false
