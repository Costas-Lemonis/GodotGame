# GENERATOR
# Needs a fuse to start. When active, it turns on the level lights
# and makes them flicker..
extends Area2D

var is_activated = false
var message_active = false   # prevents spamming the message

@onready var status_label = $StatusLabel   # shows "FUSE REQUIRED" / "GENERATOR ACTIVATED"

# Placement Sound
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Light flickering settings
var flicker_timer = 0.0
var flicker_interval = 0.08   # seconds between each flicker
var lights: Array[Light2D] = []


func _ready() -> void:
	status_label.hide()

	# Get all generator lights
	# (every light in the "generator_lights" group, start them turned off)
	for light in get_tree().get_nodes_in_group("generator_lights"):
		if light is Light2D:
			lights.append(light)
			light.enabled = false


# Every frame: flicker the lights if the generator is on
func _process(delta: float) -> void:
	if is_activated:
		flicker_timer += delta

		if flicker_timer >= flicker_interval:
			flicker_timer = 0.0
			flicker_lights()


# Player interaction: use a fuse to activate
func interact(player: Node2D) -> void:
	if is_activated:
		return

	if "fuse" in player.inventory_items:
		player.remove_inventory_item("fuse")
		activate_generator()
	else:
		show_missing_fuse_message()


# Shows "FUSE REQUIRED" for 2 seconds
func show_missing_fuse_message() -> void:
	if message_active:
		return

	message_active = true
	status_label.text = "FUSE REQUIRED"
	status_label.show()

	await get_tree().create_timer(2.0).timeout

	status_label.hide()
	message_active = false


# Turns the generator and all lights on
func activate_generator() -> void:
	is_activated = true

	# Enable all lights
	for light in lights:
		light.enabled = true

	status_label.text = "GENERATOR ACTIVATED"
	status_label.show()
	
	# Play pickup sound
	pickup_sound.play()
# Complete Generator objective
	var objective_ui = get_tree().get_first_node_in_group("objective_ui")

	if objective_ui:
		objective_ui.complete_objective("generator")
	print("Generator Activated!")


# Gives every light a random brightness (flicker effect)
func flicker_lights() -> void:
	for light in lights:
		# Random brightness
		light.energy = randf_range(0.3, 1.2)
