extends VideoStreamPlayer
@export var sagame: PackedScene

func _on_finished() -> void:
	get_tree().change_scene_to_packed(sagame)
