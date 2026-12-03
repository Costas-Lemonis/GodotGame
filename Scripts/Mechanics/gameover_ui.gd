# GAME OVER SCREEN
# Hidden until the player dies. Offers Restart and Main Menu buttons..
extends CanvasLayer


@onready var panel = $ColorRect
@onready var restart_button = $ColorRect/VBoxContainer/RestartButton
@onready var main_menu_button = $ColorRect/VBoxContainer/MainMenuButton


func _ready() -> void:
	# Keep working while the game is paused (the player's death pauses it)
	process_mode = Node.PROCESS_MODE_ALWAYS

	# Group lets the player find this screen easily
	add_to_group("game_over_ui")

	panel.hide()

	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)


# Called by the player when he dies
func show_game_over() -> void:
	panel.show()


# Unpause and reload the level
func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


# Unpause and go back to the main menu
func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/mainScene.tscn")
