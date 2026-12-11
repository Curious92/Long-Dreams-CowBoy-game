extends Node2D

@export var niveles: Array[PackedScene]

var _nivel_actual: int = 1
var _nivel_instanciado: Node

func _ready() -> void:
	_crear_nivel(_nivel_actual)

func _crear_nivel(numero_nivel: int) -> void:
	_nivel_instanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_instanciado)

	var personajes := get_tree().get_nodes_in_group("personajes")
	personajes[0].personaje_muerto.connect(_reiniciar_nivel, CONNECT_ONE_SHOT)

func _eliminar_nivel() -> void:
	remove_child.call_deferred(_nivel_instanciado)
	_nivel_instanciado.queue_free()

func _reiniciar_nivel():
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
