extends Area2D

@export var required_item_id: String = "painting"

var is_completed = false

@onready var restored_sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	restored_sprite.hide()


func interact(player: Node2D) -> void:

	if is_completed:
		return

	if required_item_id in player.inventory_items:
		place_object(player)
	else:
		print("You need: ", player.get_item_name(required_item_id))


func place_object(player: Node2D) -> void:

	player.remove_inventory_item(required_item_id)

	is_completed = true

	restored_sprite.show()

	# Update Objectives UI
	var objective_ui = get_tree().get_first_node_in_group("objective_ui")

	if objective_ui:
		objective_ui.complete_objective(required_item_id)

	print(required_item_id, " successfully placed!")
