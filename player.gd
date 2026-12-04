extends CharacterBody2D

const SPEED = 300.0
const ACCELERATION = 1000.0
const FRICTION = 1200.0
var movement_enabled: bool = true


func _physics_process(delta: float) -> void:
	var direction: float = 0.0

	if movement_enabled:
		direction = Input.get_action_strength("move_right")

	if direction != 0.0:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)

	move_and_slide()
