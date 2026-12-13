extends Node2D
@export var video: VideoStreamPlayer
func _ready() -> void:
	get_tree().paused
	video.play()
	await video.finished
