# PLACEMENT SPOT
# A spot (e.g. empty painting frame or statue base) where the player places
# an item to "restore" it and complete an objective..
extends Area2D

# Which item is needed here ("painting" or "statue")
@export var required_item_id: String = "painting"

var is_completed = false

# The "restored" picture, hidden until the item is placed
@onready var restored_sprite: Sprite2D = $Sprite2D

# Placement Sound
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	restored_sprite.hide()


# Place the item if the player has it, otherwise print what is needed
func interact(player: Node2D) -> void:

	if is_completed:
		return

	if required_item_id in player.inventory_items:
		place_object(player)
	else:
		print("You need: ", player.get_item_name(required_item_id))


# Takes the item, shows the restored sprite and updates the objectives
func place_object(player: Node2D) -> void:

	player.remove_inventory_item(required_item_id)

	is_completed = true

	restored_sprite.show()

	# Update Objectives UI
	var objective_ui = get_tree().get_first_node_in_group("objective_ui")

	if objective_ui:
		objective_ui.complete_objective(required_item_id)
	
	# Play pickup sound
	pickup_sound.play()
	print(required_item_id, " successfully placed!")
