# INTRO SCREEN
# Shows the intro and keeps the game paused until the player presses Space..
extends CanvasLayer

func _ready() -> void:
	# Keep reading input while the game is paused
	process_mode = Node.PROCESS_MODE_ALWAYS

	# Πάγωμα του παιχνιδιού μέχρι να πατήσει Space
	# (Freeze the game until Space is pressed)
	get_tree().paused = true


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed and not event.echo and event.keycode == KEY_SPACE:

			# Κρύβουμε το Intro
			# (Hide the intro)
			hide()

			# Stop listening for input after the intro
			set_process_input(false)

			# Ξεκινάει το παιχνίδι
			# (Start the game)
			get_tree().paused = false

			# Δεν αφήνουμε το Space να ενεργοποιήσει το Jump
			# (Stop Space from also triggering a jump)
			get_viewport().set_input_as_handled()
