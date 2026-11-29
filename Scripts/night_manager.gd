extends Node

signal night_completed

@export var night_duration_seconds: float = 360.0
@export var starting_hour: int = 0

var time_remaining: float = 0.0
var night_is_over: bool = false

@onready var time_label: Label = $CanvasLayer/TimeLabel
@onready var victory_canvas: CanvasLayer = $CanvasLayer/VictoryCanvas


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	time_remaining = night_duration_seconds
	victory_canvas.hide()

	update_ui()


func _process(delta: float) -> void:
	if night_is_over:
		return

	time_remaining = maxf(time_remaining - delta, 0.0)

	update_ui()

	if time_remaining <= 0.0:
		complete_night()


func _input(event: InputEvent) -> void:
	if not night_is_over:
		return

	if event is InputEventKey:
		if event.pressed and not event.echo and event.keycode == KEY_SPACE:
			get_viewport().set_input_as_handled()

			get_tree().paused = false
			get_tree().change_scene_to_file("res://Scenes/mainScene.tscn")


func update_ui() -> void:
	var elapsed = night_duration_seconds - time_remaining
	var game_minutes = int((elapsed / night_duration_seconds) * 360.0)

	var total_minutes = (starting_hour * 60 + game_minutes) % 1440

	var hours = int(total_minutes / 60)
	var minutes = total_minutes % 60

	var display_hour = hours % 12

	if display_hour == 0:
		display_hour = 12

	var period = "AM" if hours < 12 else "PM"

	var hours_left = int(ceil(time_remaining / (night_duration_seconds / 6.0)))

	if time_remaining <= 0.0:
		hours_left = 0

	time_label.text = "%02d:%02d %s\n%d HOURS UNTIL END OF SHIFT" % [
		display_hour,
		minutes,
		period,
		hours_left
	]


func complete_night() -> void:
	night_is_over = true

	time_label.text = "06:00 AM"

	victory_canvas.show()

	get_tree().paused = true

	night_completed.emit()

	print("THE NIGHT IS OVER! YOU SURVIVED!")
