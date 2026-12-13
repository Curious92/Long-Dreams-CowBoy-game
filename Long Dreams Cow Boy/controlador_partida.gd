class_name ControladorPartida
extends Node

@export var guardado: DatosPartida
var _ruta: String = "user://guardado.tres"

func guardar_partida():
	guardado.nivel = ControladorGlobal.nivel
	ResourceSaver.save(guardado, _ruta)
func cargar_partida():
	if ResourceLoader.exists(_ruta):
		guardado = load(_ruta)
		
		ControladorGlobal.nivel = guardado.nivel
