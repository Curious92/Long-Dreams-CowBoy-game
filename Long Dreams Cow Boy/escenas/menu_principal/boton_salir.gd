extends Button
@export var _hover_sound: AudioStreamPlayer
@export var select_sound: AudioStreamPlayer

func _on_mouse_entered() -> void:
	if _on_mouse_entered:
		_hover_sound.play()

func _on_pressed() -> void:
	select_sound.play()
	await select_sound.finished
	get_tree().quit()
