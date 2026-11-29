
extends Area2D

@export var required_key_id: String = "red_key"
@export var connected_door: Area2D

var is_open = false
var locked_message_active = false

@onready var door_sprite = $Sprite2D
@onready var locked_label = $LockedLabel


func _ready() -> void:
	locked_label.hide()


func interact(player: Node2D) -> void:

	if is_open:
		teleport_player(player)
		return

	if player.has_key(required_key_id):
		player.remove_inventory_item(required_key_id)
		unlock_door()
		teleport_player(player)
	else:
		show_locked_message()


func unlock_door() -> void:
	is_open = true
	locked_label.hide()

	# Ξεκλείδωμα και της συνδεδεμένης πόρτας
	if connected_door != null:
		connected_door.is_open = true
		connected_door.locked_label.hide()


func teleport_player(player: Node2D) -> void:

	if connected_door == null:
		print("No connected door assigned!")
		return

	var destination = connected_door.get_node("EntryPosition")

	player.global_position = destination.global_position

	print("Player used connected door!")


func show_locked_message() -> void:
	if locked_message_active:
		return

	locked_message_active = true
	locked_label.show()

	await get_tree().create_timer(2.0).timeout

	locked_label.hide()
	locked_message_active = false
