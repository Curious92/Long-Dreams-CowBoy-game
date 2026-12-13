extends Button
@export var select_sound: AudioStreamPlayer
@export var intro: PackedScene
@export var _hover_sound: AudioStreamPlayer
func _on_mouse_entered() -> void:
	if _on_mouse_entered:
		_hover_sound.play()
func _on_pressed():
	jugar()

func jugar() -> void:
		select_sound.play()
		await select_sound.finished
		get_tree().change_scene_to_packed(intro)
