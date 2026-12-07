extends Control

@export var tween_intensity: float
@export var tween_duration: float

@export var load: Button
@export var play: Button
@export var exit: Button

func _process(delta: float) -> void:
	btn_hovered(play)
	btn_hovered(exit)
	btn_hovered(load)
func start_tween(object: Object, property: String, final_val: Variant, duration):
	var tween := create_tween()
	tween.tween_property(object, property, final_val, duration)

func btn_hovered(button: Button):
	button.pivot_offset = button.size / 2
	if button.is_hovered():
		start_tween(button, "scale", Vector2.ONE * tween_intensity, tween_duration)
	else:
		start_tween(button, "scale", Vector2.ONE, tween_duration)
