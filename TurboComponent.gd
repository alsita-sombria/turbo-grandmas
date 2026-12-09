class_name TurboComponent
extends Node

#variables que se usaran para controlar el consumo, potencia y cantidad de turbo
@export var cantidad_turbo:float = 100.0
@export var consumo:float = 10.0
@export var potencia:float = 10000.0

#variable que define si el turbo esta activo o no
var turbo_activo:bool = false


func usar_turbo(delta:float, boton_turbo:bool, is_moving:bool) -> void:
	if is_moving and boton_turbo and cantidad_turbo > 0.0:
		turbo_activo = true
		cantidad_turbo = max(cantidad_turbo - consumo * delta, 0.0)
	else:
		turbo_activo = false
