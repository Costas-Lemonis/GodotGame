# BASIC INTERACTABLE
# Simple template/test object: only prints a message when interacted with..
extends Area2D

func interact(player: Node2D) -> void:
	print("Object interacted!")
