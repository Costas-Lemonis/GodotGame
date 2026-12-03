# HIDING SPOT
# A place (locker, closet, etc.) where the player can hide from enemies..
extends Area2D
# Placement Sound
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D
# Tell the player to hide inside this spot
func interact(player: Node2D) -> void:
#	 Play pickup sound
	pickup_sound.play()
	if player.has_method("enter_hiding"):
		player.enter_hiding(self)
		
