
extends CharacterBody2D

@export var left_point: Marker2D
@export var right_point: Marker2D
@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

const PATROL_SPEED = 100.0
const CHASE_SPEED = 150.0

const DETECTION_RANGE = 1300.0
const LOSE_RANGE = 300.0

var is_frozen = false
var direction = -1

var player: Node2D = null

enum EnemyState {
	PATROL,
	CHASE
}

var current_state = EnemyState.PATROL


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	pickup_sound.play()
	$KillArea.body_entered.connect(_on_kill_area_body_entered)


func _physics_process(delta: float) -> void:

	# Αν φωτίζεται από τον φακό, παγώνει
	if is_frozen:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	if not is_instance_valid(player):
		velocity.x = 0.0
		move_and_slide()
		return

	var distance = global_position.distance_to(player.global_position)

	# Έλεγχος αν πρέπει να ξεκινήσει ή να σταματήσει το κυνήγι
	if current_state == EnemyState.PATROL:
		if distance <= DETECTION_RANGE and not player.is_hidden:
			current_state = EnemyState.CHASE

	elif current_state == EnemyState.CHASE:
		if player.is_hidden or distance >= LOSE_RANGE:
			current_state = EnemyState.PATROL

	# PATROL
	if current_state == EnemyState.PATROL:

		if left_point != null and right_point != null:

			if global_position.x <= left_point.global_position.x:
				direction = 1

			elif global_position.x >= right_point.global_position.x:
				direction = -1

		velocity.x = direction * PATROL_SPEED

	# CHASE
	elif current_state == EnemyState.CHASE:

		direction = sign(player.global_position.x - global_position.x)
		velocity.x = direction * CHASE_SPEED

	move_and_slide()


func set_frozen(value: bool) -> void:
	is_frozen = value

	if is_frozen:
		velocity = Vector2.ZERO

func _on_kill_area_body_entered(body: Node2D) -> void:

	if body.is_in_group("player") and not body.is_hidden:
		if body.has_method("die"):
			body.die()
