# ENEMY (GHOST / STATUE)
# Patrols between two points, chases the player when close, and gets
# frozen / pushed back by the player's flashlight. Kills the player on touch
# (unless the player is hiding)..
extends CharacterBody2D

# Patrol limits (Marker2D nodes placed in the editor)
@export var left_point: Marker2D
@export var right_point: Marker2D
# Ambient sound that plays from the enemy
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Speeds
const PATROL_SPEED = 100.0
const CHASE_SPEED = 150.0
const RETREAT_SPEED = 225.0   # speed when running away from the light

# Distances (in pixels): start chasing / give up chasing
const DETECTION_RANGE = 1300.0
const LOSE_RANGE = 700.0

var is_frozen = false          # frozen by flashlight
var player_in_light = false    # enemy is inside the flashlight beam
var direction = -1             # -1 = left, 1 = right

var player: CharacterBody2D = null

# The two behaviours of the enemy
enum EnemyState {
	PATROL,
	CHASE
}

var current_state = EnemyState.PATROL


func _ready() -> void:
	# Find the player and start the ambient sound
	player = get_tree().get_first_node_in_group("player") as CharacterBody2D
	pickup_sound.play()
	# When something enters the kill area, check if it is the player
	$KillArea.body_entered.connect(_on_kill_area_body_entered)


func _physics_process(delta: float) -> void:

	# If the player no longer exists, just stand still
	if not is_instance_valid(player):
		velocity.x = 0.0
		move_and_slide()
		return

	# --------------------------------
	# FLASHLIGHT / RETREAT
	# --------------------------------
	# In the light: stop, but run backwards if the player walks toward it

	if player_in_light and not player.is_hidden:

		# Which side of the enemy the player is on
		var direction_to_statue = sign(
			global_position.x - player.global_position.x
		)

		# Is the player moving toward the enemy?
		var player_is_approaching = (
			direction_to_statue != 0
			and player.velocity.x * direction_to_statue > 0
		)

		if player_is_approaching:
			velocity.x = direction_to_statue * RETREAT_SPEED
		else:
			velocity.x = 0.0

		move_and_slide()
		return

	# --------------------------------
	# FREEZE
	# --------------------------------
	# Frozen enemies don't move at all

	if is_frozen:
		velocity.x = 0.0
		move_and_slide()
		return

	# --------------------------------
	# DISTANCE
	# --------------------------------
	# Horizontal distance to the player

	var distance = absf(
		global_position.x - player.global_position.x
	)

	# --------------------------------
	# PATROL / CHASE STATE
	# --------------------------------
	# Switch between the two states depending on distance and hiding

	if current_state == EnemyState.PATROL:

		# Player is close and visible -> chase
		if distance <= DETECTION_RANGE and not player.is_hidden:
			current_state = EnemyState.CHASE

	elif current_state == EnemyState.CHASE:

		# Player hid or got far away -> go back to patrol
		if player.is_hidden or distance >= LOSE_RANGE:
			current_state = EnemyState.PATROL

	# --------------------------------
	# PATROL
	# --------------------------------
	# Walk back and forth between the two points

	if current_state == EnemyState.PATROL:

		if left_point != null and right_point != null:

			# Turn around at each end
			if global_position.x <= left_point.global_position.x:
				direction = 1

			elif global_position.x >= right_point.global_position.x:
				direction = -1

		velocity.x = direction * PATROL_SPEED

	# --------------------------------
	# CHASE
	# --------------------------------
	# Run toward the player

	elif current_state == EnemyState.CHASE:
		
		direction = sign(
			player.global_position.x - global_position.x
		)

		velocity.x = direction * CHASE_SPEED

	move_and_slide()


# --------------------------------
# FLASHLIGHT FUNCTIONS
# --------------------------------
# Called by the player script

# Freeze or unfreeze the enemy
func set_frozen(value: bool) -> void:
	is_frozen = value

	if is_frozen:
		velocity.x = 0.0


# Tell the enemy if it is inside the flashlight beam
func set_player_in_light(value: bool) -> void:
	player_in_light = value

	if value:
		velocity.x = 0.0


# --------------------------------
# KILL PLAYER
# --------------------------------

# Kills the player if he touches the enemy and is not hiding
func _on_kill_area_body_entered(body: Node2D) -> void:

	if body.is_in_group("player") and not body.is_hidden:

		if body.has_method("die"):
			body.die()
