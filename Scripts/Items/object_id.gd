# KEY PICKUP (WITH SOUND)
# Same as key.gd, but plays a pickup sound..
extends Area2D
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D
@export var key_id: String = "red_key"   # which key this is

func interact(player: Node2D) -> void:
	# Save the key and put it in the inventory
	# Play pickup sound
	
	pickup_sound.play()
	
	player.collect_key(key_id)
	player.add_inventory_item(key_id)

	# Wait until sound finishes before removing object
	#await pickup_sound.finished

	# Remove the key from the world
	queue_free()
