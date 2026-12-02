# HIDING SPOT
# A place (locker, closet, etc.) where the player can hide from enemies..
extends Area2D

# Tell the player to hide inside this spot
func interact(player: Node2D) -> void:
	if player.has_method("enter_hiding"):
		player.enter_hiding(self)
