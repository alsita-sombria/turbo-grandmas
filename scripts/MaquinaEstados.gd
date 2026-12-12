class_name MaquinaEstados
extends Node

#variable para controlar el player
@onready var player:CharacterBody2D = self.owner

@export var sprite: AnimatedSprite2D 

#variables de gravedad, velocidad base y aceleracion
@export var JUMP_VELOCITY: float = -400.0
@export var max_speed: float = 700.0
@export var gravedad:float = 800.0
@export var aceleracion:float = 1300.0

#niveles de velocidad
var nivel1 

#estados del player
enum STATE{
	IDLE,
	NORMAL,
	SALTO,
	CAIDA,
	NIVEL1,
	NIVEL2,
	NIVEL3,
	NIVEL4,
	DEMENCIA_SENIL
}

#estado inicial del player
var estado_actual:STATE = STATE.IDLE



func _physics_process(delta: float):
	var direccion:float = Input.get_axis("izquierda", "derecha")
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
			player.velocity.x = move_toward(player.velocity.x, direccion * max_speed, aceleracion * delta )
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
	
	if Input.is_action_pressed("izquierda"):
			sprite.flip_h = true
	elif Input.is_action_pressed("derecha"):
		sprite.flip_h = false
