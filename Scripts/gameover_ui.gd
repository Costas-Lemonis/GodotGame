
extends CanvasLayer


@onready var panel = $ColorRect
@onready var restart_button = $ColorRect/VBoxContainer/RestartButton
@onready var main_menu_button = $ColorRect/VBoxContainer/MainMenuButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	add_to_group("game_over_ui")

	panel.hide()

	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)


func show_game_over() -> void:
	panel.show()


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/mainScene.tscn")
