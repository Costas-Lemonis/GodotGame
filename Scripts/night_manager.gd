# NIGHT MANAGER
# Runs the night timer (a 6-hour shift shown as a clock). When time runs out,
# the player wins. Space then returns to the main menu..
extends Node

# Emitted when the night ends
signal night_completed

@export var night_duration_seconds: float = 360.0   # real seconds for the whole night
@export var starting_hour: int = 0                  # in-game start time (0 = 12 AM)

var time_remaining: float = 0.0
var night_is_over: bool = false

@onready var time_label: Label = $CanvasLayer/TimeLabel
@onready var victory_canvas: CanvasLayer = $CanvasLayer/VictoryCanvas


func _ready() -> void:
	# Keep running even if the game is paused
	process_mode = Node.PROCESS_MODE_ALWAYS

	time_remaining = night_duration_seconds
	victory_canvas.hide()

	update_ui()


# Every frame: count the time down
func _process(delta: float) -> void:
	if night_is_over:
		return

	time_remaining = maxf(time_remaining - delta, 0.0)

	update_ui()

	if time_remaining <= 0.0:
		complete_night()


# After victory: Space goes back to the main menu
func _input(event: InputEvent) -> void:
	if not night_is_over:
		return

	if event is InputEventKey:
		if event.pressed and not event.echo and event.keycode == KEY_SPACE:
			get_viewport().set_input_as_handled()

			get_tree().paused = false
			get_tree().change_scene_to_file("res://Scenes/mainScene.tscn")


# Converts the remaining time into a clock text (e.g. "03:20 AM")
# plus "X HOURS UNTIL END OF SHIFT"
func update_ui() -> void:
	# Time passed -> in-game minutes (360 minutes = 6 hours)
	var elapsed = night_duration_seconds - time_remaining
	var game_minutes = int((elapsed / night_duration_seconds) * 360.0)

	var total_minutes = (starting_hour * 60 + game_minutes) % 1440

	var hours = int(total_minutes / 60)
	var minutes = total_minutes % 60

	# 24h -> 12h format
	var display_hour = hours % 12

	if display_hour == 0:
		display_hour = 12

	var period = "AM" if hours < 12 else "PM"

	# Hours left until the end of the shift
	var hours_left = int(ceil(time_remaining / (night_duration_seconds / 6.0)))

	if time_remaining <= 0.0:
		hours_left = 0

	time_label.text = "%02d:%02d %s\n%d HOURS UNTIL END OF SHIFT" % [
		display_hour,
		minutes,
		period,
		hours_left
	]


# The player survived: show victory screen and pause the game
func complete_night() -> void:
	night_is_over = true

	time_label.text = "06:00 AM"

	victory_canvas.show()

	get_tree().paused = true

	night_completed.emit()

	print("THE NIGHT IS OVER! YOU SURVIVED!")
