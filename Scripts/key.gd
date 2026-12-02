# KEY PICKUP
# A collectible key. Its ID decides which door it opens.
extends Area2D

# Set in the editor, e.g. "red_key", "green_key"
@export var key_id: String = "red_key"

# Add the key to the player's keys and inventory, then remove it from the world
func interact(player: Node2D) -> void:
	player.collect_key(key_id)
	player.add_inventory_item(key_id)
	queue_free()
