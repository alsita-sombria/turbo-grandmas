class_name MaquinaEstados
extends Node

#variable para controlar el player
@onready var player:CharacterBody2D = self.owner

#variables de gravedad y velocidad base
@export var JUMP_VELOCITY: float = -400.0
@export var max_speed: float = 2000.0
@export var gravedad:float = 800.0


#estados del player
enum STATE{
	IDLE,
	NORMAL,
	SALTO,
	CAIDA
}

var estado_actual:STATE = STATE.IDLE



func _physics_process(delta: float):
	var direccion:float = Input.get_axis("izquierda", "derecha")
	player.velocity.x = direccion * max_speed
	#aplicando gravedad
	if not player.is_on_floor():
		player.velocity.y += gravedad * delta
	
	
	match estado_actual:
		STATE.IDLE:
			player.velocity.x = 0.0
			if not player.is_on_floor() and player.velocity.y > 0.0:
				estado_actual = STATE.CAIDA
				
			elif Input.is_action_just_pressed("espacio") and player.is_on_floor():
				player.velocity.y = JUMP_VELOCITY
				estado_actual = STATE.SALTO
				
			elif direccion != 0.0:
				estado_actual = STATE.NORMAL
				
		STATE.NORMAL:		
			if not player.is_on_floor() and player.velocity.y > 0.0:
				estado_actual = STATE.CAIDA

			elif Input.is_action_just_pressed("espacio") and player.is_on_floor():
					player.velocity.y = JUMP_VELOCITY
					estado_actual = STATE.SALTO
					
			elif direccion == 0.0:
				estado_actual = STATE.IDLE
				
		STATE.SALTO:
			player.velocity.x = direccion * max_speed
			if player.is_on_floor():
				estado_actual = STATE.NORMAL if direccion != 0.0 else STATE.IDLE
		STATE.CAIDA:
			if player.is_on_floor():
				estado_actual = STATE.NORMAL if direccion != 0.0 else STATE.IDLE 
	player.move_and_slide()
