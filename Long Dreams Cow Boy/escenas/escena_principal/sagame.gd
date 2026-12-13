extends Node2D
@export var niveles: Array[PackedScene]
@export var controlador_partida: ControladorPartida
@export var sonido_muerte: AudioStreamPlayer2D
var _nivel_actual: int = 1
var _nivel_instanciado: Node

func _ready() -> void:
	if ControladorGlobal.nivel > 1:
		_cargar_nivel()
	else:
		_crear_nivel(_nivel_actual)

func _crear_nivel(numero_nivel: int) -> void:
	_nivel_instanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_instanciado)
	
	var personajes := get_tree().get_nodes_in_group("personajes")
	personajes[0].personaje_muerto.connect(_reiniciar_nivel, CONNECT_ONE_SHOT)
	
	var metas := get_tree().get_nodes_in_group("meta")
	metas[0].meta_alcanzada.connect(siguiente_nivel, CONNECT_ONE_SHOT)
	
	ControladorGlobal.nivel = numero_nivel
	controlador_partida.guardar_partida()
func _eliminar_nivel() -> void:
	remove_child.call_deferred(_nivel_instanciado)
	_nivel_instanciado.queue_free()

func _reiniciar_nivel():
	sonido_muerte.play()
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
func _cargar_nivel():
	_nivel_actual = ControladorGlobal.nivel
	_crear_nivel.call_deferred(_nivel_actual)
func siguiente_nivel():
	_nivel_actual += 1
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
