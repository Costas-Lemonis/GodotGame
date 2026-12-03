# FUSE PICKUP
# A collectible fuse. Needed to turn on the generator.
extends Area2D

# Give the fuse to the player and remove it from the world
func interact(player: Node2D) -> void:
	player.add_inventory_item("fuse")
	queue_free()
