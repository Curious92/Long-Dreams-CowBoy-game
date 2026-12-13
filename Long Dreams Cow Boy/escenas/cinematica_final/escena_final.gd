extends VideoStreamPlayer
@export var nivel_3: PackedScene

func _on_finished() -> void:
	get_tree().change_scene_to_packed(nivel_3)
