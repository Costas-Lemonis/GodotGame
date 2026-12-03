# PAUSE MENU
# Esc (ui_cancel) opens/closes it and pauses the game..
extends CanvasLayer


func _ready() -> void:
	# Must keep working while the game is paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()


func _process(delta: float) -> void:
	pass


# Esc toggles the pause menu
func _input(event):
	if event.is_action_pressed("ui_cancel"):
		if visible:
			_on_btn_resume_pressed()
		else:
			show()
			get_tree().paused = true


# Resume button: unpause and close the menu
func _on_btn_resume_pressed() -> void:
	get_tree().paused = false
	hide()


# Restart button: reload the level
func _on_btn_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


# Main Menu button
func _on_btn_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/mainScene.tscn")


# Quit button: close the game
func _on_btn_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().quit()
