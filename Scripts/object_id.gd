extends Area2D
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D
@export var key_id: String = "red_key"

func interact(player: Node2D) -> void:
	player.collect_key(key_id)
	player.add_inventory_item(key_id)
	# Play pickup sound
	pickup_sound.play()

	# Wait until sound finishes before removing object
	#await pickup_sound.finished

	queue_free()
