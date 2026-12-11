extends Button
@export var select_sound: AudioStreamPlayer
@export var sagame: PackedScene
@export var _hover_sound: AudioStreamPlayer
@export var intro: VideoStreamPlayer
func _on_mouse_entered() -> void:
	if _on_mouse_entered:
		_hover_sound.play()

func _ready() -> void:
	pass
func _on_pressed() -> void:
	select_sound.play()
	await select_sound.finished
	intro.play()
	await intro.finished
	get_tree().change_scene_to_packed(sagame)
