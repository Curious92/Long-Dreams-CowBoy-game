extends Area2D

@export var caja_escena: PackedScene
@export var textura_presionado: Texture2D
@export var _punto: Marker2D
@export var _sprite: Sprite2D
var _textura_normal: Texture2D
var _cooldown := 15.0
var _en_cooldown := false
var _caja: Node2D

func _ready() -> void:
	_textura_normal = _sprite.texture
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _en_cooldown or not body.is_in_group("personajes"):
		return
	_en_cooldown = true
	if textura_presionado:
		_sprite.texture = textura_presionado

	_aparecer_caja()

	var espera := create_tween()
	espera.tween_interval(_cooldown)
	espera.tween_callback(_terminar_cooldown)

func _terminar_cooldown() -> void:
	_en_cooldown = false
	_sprite.texture = _textura_normal
	if is_instance_valid(_caja):
		_caja.queue_free()

func _aparecer_caja() -> void:
	var nivel := get_parent() as Node2D
	_caja = caja_escena.instantiate() as Node2D
	_caja.position = nivel.to_local(_punto.global_position)
	nivel.add_child.call_deferred(_caja)
