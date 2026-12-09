extends CharacterBody2D

@onready var movement:MovementComponent = $MovementComponent
@onready var turbo:TurboComponent = $TurboComponent

func _physics_process(delta: float) -> void:
	var on_floor := is_on_floor()
	var direccion := Input.get_axis("ui_left", "ui_right")
	var jump_pressed := Input.is_action_just_pressed("espacio")
	var boton_turbo := Input.is_action_pressed("shift")
	var is_moving := not is_zero_approx(direccion)
	 
	#entregando argumentos a la funcion de componente de turbo
	turbo.usar_turbo(delta, boton_turbo, is_moving)
	
	#entregando argumentos a las funciones del componente de movimiento
	velocity = movement.gravedad_aplicada(velocity, get_gravity(), on_floor, delta)
	velocity = movement.salto(velocity, jump_pressed, on_floor)
	velocity = movement.movimiento_horizontal(velocity, direccion, turbo.turbo_activo, turbo.potencia, delta)
	move_and_slide()
