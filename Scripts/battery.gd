
extends Area2D

@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D


func interact(player: Node2D) -> void:

	player.add_inventory_item("battery")

	print("Battery collected!")

	# Play pickup sound
	pickup_sound.play()

	# Wait until sound finishes before removing object
	await pickup_sound.finished

	queue_free()
