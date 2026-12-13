extends Button
@export var select_sound: AudioStreamPlayer
@export var _hover_sound: AudioStreamPlayer
@export var controlador_partida: ControladorPartida
@export var boton_jugar: Button
func _on_mouse_entered() -> void:
	if _on_mouse_entered:
		_hover_sound.play()

func _cargar():
	controlador_partida.cargar_partida()
	get_tree().change_scene_to_file("res://escenas/escena_principal/sagame.tscn")

func _on_pressed() -> void:
	select_sound.play()
	await select_sound.finished
	_cargar()
