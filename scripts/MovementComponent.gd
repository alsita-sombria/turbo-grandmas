class_name  MovementComponent
extends Node

#variables para el movimiento basico y aceleracion
@export var JUMP_VELOCITY = -400.0
@export var max_speed: float = 2000.0
@export var aceleration: float = 2500.0
@export var friccion: float = 1250.0

func gravedad_aplicada(velocity:Vector2, gravedad: Vector2, on_floor:bool, delta:float):
	if not on_floor:
		velocity += gravedad * delta
	return velocity

func salto(velocity: Vector2, jump_pressed: bool, on_floor:bool):
	if jump_pressed and on_floor:
		velocity.y = JUMP_VELOCITY
	return velocity

func movimiento_horizontal(velocity:Vector2, direction:float, turbo_activo:bool, potencia:float, delta:float):
	#if turbo_activo and direction != 0.0:
		#velocity.x *= 1.0 + (potencia - 1.0) * delta
	
	var tope := potencia if turbo_activo else max_speed
	if direction:
		velocity.x = move_toward(velocity.x, direction * tope, aceleration * delta)
	else:
		velocity.x = lerp(velocity.x, 0.0, clampf(friccion * delta, 0.0, 1.0))
	return velocity
