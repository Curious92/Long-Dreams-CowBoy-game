extends Area2D
signal meta_alcanzada
var _usada := false

func _ready() -> void:
	add_to_group("meta")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _usada or not body.is_in_group("personajes"):
		return
	_usada = true
	meta_alcanzada.emit()
