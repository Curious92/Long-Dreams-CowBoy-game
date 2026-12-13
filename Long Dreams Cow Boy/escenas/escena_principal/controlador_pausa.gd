extends Control

@export var _res_but: Button
@export var _exit_but: Button

func _ready() -> void:
	hide()
	_exit_but.pressed.connect(get_tree().quit)
	_res_but.pressed.connect(_close)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pausa"):
		if get_tree().paused:
			_close()
		else:
			_open()
		get_viewport().set_input_as_handled()

func _open() -> void:
	get_tree().paused = true
	show()

func _close() -> void:
	get_tree().paused = false
	hide()
