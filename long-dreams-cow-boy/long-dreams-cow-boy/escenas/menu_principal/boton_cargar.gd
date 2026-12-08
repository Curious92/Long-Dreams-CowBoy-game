extends Button
@export var select_sound: AudioStreamPlayer
@export var _hover_sound: AudioStreamPlayer

func _on_mouse_entered() -> void:
	if _on_mouse_entered:
		_hover_sound.play()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_pressed() -> void:
	select_sound.play()
	await select_sound.finished
