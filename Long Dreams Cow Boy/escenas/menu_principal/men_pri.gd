extends Control

@export var tween_intensity: float
@export var tween_duration: float

@export var _load: Button
@export var _play: Button
@export var _exit: Button

func _process(_delta: float) -> void:
	butt_hovered(_play)
	butt_hovered(_exit)
	butt_hovered(_load)
func start_tween(object: Object, property: String, final_val: Variant, duration):
	var tween := create_tween()
	tween.tween_property(object, property, final_val, duration)

func butt_hovered(button: Button):
	button.pivot_offset = button.size / 2
	if button.is_hovered():
		start_tween(button, "scale", Vector2.ONE * tween_intensity, tween_duration)
	else:
		start_tween(button, "scale", Vector2.ONE, tween_duration)
