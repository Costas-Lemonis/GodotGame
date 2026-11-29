extends Area2D

func interact(player: Node2D) -> void:
	player.add_inventory_item("battery")
	print("Battery collected!")
	queue_free()
