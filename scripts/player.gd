extends CharacterBody2D


const JUMP_VELOCITY = -400.0

#variables para mecanica de aceleracion de movimiento
const max_speed: float = 500.0
const aceleration: float = 1500.0
const friccion: float = 1000.0
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = move_toward(velocity.x, direction * max_speed, aceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friccion * delta)

	move_and_slide()
