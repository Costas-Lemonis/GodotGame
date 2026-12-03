# BATTERY PICKUP
# A collectible battery. The player picks it up to recharge the flashlight later..
extends Area2D

# Sound played when the battery is picked up
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D


# Called by the player when pressing the interact key near this object
func interact(player: Node2D) -> void:

	# Give the player one battery (batteries stack in the inventory)
	player.add_inventory_item("battery")

	print("Battery collected!")

	# Play pickup sound
	pickup_sound.play()

	# Wait until sound finishes before removing object
	await pickup_sound.finished

	# Remove the battery from the world
	queue_free()
