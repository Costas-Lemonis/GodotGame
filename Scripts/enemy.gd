
extends CharacterBody2D

@export var left_point: Marker2D
@export var right_point: Marker2D
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

const PATROL_SPEED = 100.0
const CHASE_SPEED = 150.0
const RETREAT_SPEED = 225.0

const DETECTION_RANGE = 1300.0
const LOSE_RANGE = 700.0

var is_frozen = false
var player_in_light = false
var direction = -1

var player: CharacterBody2D = null

enum EnemyState {
	PATROL,
	CHASE
}

var current_state = EnemyState.PATROL


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player") as CharacterBody2D
	pickup_sound.play()
	$KillArea.body_entered.connect(_on_kill_area_body_entered)


func _physics_process(delta: float) -> void:

	if not is_instance_valid(player):
		velocity.x = 0.0
		move_and_slide()
		return

	# --------------------------------
	# FLASHLIGHT / RETREAT
	# --------------------------------

	if player_in_light and not player.is_hidden:

		var direction_to_statue = sign(
			global_position.x - player.global_position.x
		)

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

	if is_frozen:
		velocity.x = 0.0
		move_and_slide()
		return

	# --------------------------------
	# DISTANCE
	# --------------------------------

	var distance = absf(
		global_position.x - player.global_position.x
	)

	# --------------------------------
	# PATROL / CHASE STATE
	# --------------------------------

	if current_state == EnemyState.PATROL:

		if distance <= DETECTION_RANGE and not player.is_hidden:
			current_state = EnemyState.CHASE

	elif current_state == EnemyState.CHASE:

		if player.is_hidden or distance >= LOSE_RANGE:
			current_state = EnemyState.PATROL

	# --------------------------------
	# PATROL
	# --------------------------------

	if current_state == EnemyState.PATROL:

		if left_point != null and right_point != null:

			if global_position.x <= left_point.global_position.x:
				direction = 1

			elif global_position.x >= right_point.global_position.x:
				direction = -1

		velocity.x = direction * PATROL_SPEED

	# --------------------------------
	# CHASE
	# --------------------------------

	elif current_state == EnemyState.CHASE:
		
		direction = sign(
			player.global_position.x - global_position.x
		)

		velocity.x = direction * CHASE_SPEED

	move_and_slide()


# --------------------------------
# FLASHLIGHT FUNCTIONS
# --------------------------------

func set_frozen(value: bool) -> void:
	is_frozen = value

	if is_frozen:
		velocity.x = 0.0


func set_player_in_light(value: bool) -> void:
	player_in_light = value

	if value:
		velocity.x = 0.0


# --------------------------------
# KILL PLAYER
# --------------------------------

func _on_kill_area_body_entered(body: Node2D) -> void:

	if body.is_in_group("player") and not body.is_hidden:

		if body.has_method("die"):
			body.die()
