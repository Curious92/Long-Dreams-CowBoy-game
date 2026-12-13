extends CharacterBody2D

signal derrotado

enum Estado { PREPARANDO, DASH, DESCANSO, MUERTO }
const MIRA_A_LA_DERECHA := true
const VELOCIDAD_DASH := 80.0
const DASHES_POR_RONDA := 3
const PAUSA_ENTRE_DASHES := 2.5
const TIEMPO_DESCANSO := 4.0
const VIDA_MAXIMA := 3
const CAIDA_MINIMA := 40.0

@export var _sprite: AnimatedSprite2D
@export var _area_daño: Area2D
@export var _cabeza: Area2D

var _estado := Estado.PREPARANDO
var _vida := VIDA_MAXIMA
var _direccion := 1.0
var _dashes := 0
var _tiempo := 0.0

func _ready() -> void:
	_cabeza.body_entered.connect(_on_cabeza_body_entered)
	_cambiar_estado(Estado.PREPARANDO, Estado.DASH)

func _physics_process(delta: float) -> void:
	if _estado == Estado.MUERTO:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	_tiempo -= delta

	match _estado:
		Estado.PREPARANDO:
			velocity.x = 0.0
			if _tiempo <= 0.0:
				_cambiar_estado(Estado.DASH, 0.0)
		Estado.DASH:
			velocity.x = _direccion * VELOCIDAD_DASH
			for cuerpo in _area_daño.get_overlapping_bodies():
				if cuerpo.is_in_group("personajes"):
					cuerpo.morir()
		Estado.DESCANSO:
			velocity.x = 0.0
			if _tiempo <= 0.0:
				_cambiar_estado(Estado.PREPARANDO, PAUSA_ENTRE_DASHES)

	move_and_slide()

	if _estado == Estado.DASH and _choca_con_pared():
		velocity.x = 0.0
		_direccion = -_direccion
		_dashes += 1
		if _dashes >= DASHES_POR_RONDA:
			_dashes = 0
			_cambiar_estado(Estado.DESCANSO, TIEMPO_DESCANSO)
		else:
			_cambiar_estado(Estado.PREPARANDO, PAUSA_ENTRE_DASHES)

	_sprite.flip_h = (_direccion > 0.0) != MIRA_A_LA_DERECHA
	if _estado == Estado.MUERTO:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	_tiempo -= delta

	match _estado:
		Estado.PREPARANDO:
			velocity.x = 0.0
			if _tiempo <= 0.0:
				_cambiar_estado(Estado.DASH, 0.0)
		Estado.DASH:
			velocity.x = _direccion * VELOCIDAD_DASH
			for cuerpo in _area_daño.get_overlapping_bodies():
				if cuerpo.is_in_group("personajes"):
					cuerpo.morir()
		Estado.DESCANSO:
			velocity.x = 0.0
			if _tiempo <= 0.0:
				_cambiar_estado(Estado.PREPARANDO, PAUSA_ENTRE_DASHES)

	move_and_slide()

	if _estado == Estado.DASH and _choca_con_pared():
		velocity.x = 0.0
		_direccion = -_direccion
		_dashes += 1
		if _dashes >= DASHES_POR_RONDA:
			_dashes = 0
			_cambiar_estado(Estado.DESCANSO, TIEMPO_DESCANSO)
		else:
			_cambiar_estado(Estado.PREPARANDO, PAUSA_ENTRE_DASHES)

func _cambiar_estado(nuevo: Estado, duracion: float) -> void:
	_estado = nuevo
	_tiempo = duracion
	match nuevo:
		Estado.PREPARANDO:
			_sprite.modulate = Color(3.294, 0.628, 0.628, 1.0) 

func _choca_con_pared() -> bool:
	for i in get_slide_collision_count():
		if get_slide_collision(i).get_normal().x * _direccion < -0.9:
			return true
	return false

func _on_cabeza_body_entered(body: Node2D) -> void:
	var caja := body as RigidBody2D
	if _estado == Estado.MUERTO or caja == null or not caja.is_in_group("Cajas") \
			or caja.linear_velocity.y < CAIDA_MINIMA:
		return
	caja.queue_free()
	_vida -= 1
	_sprite.self_modulate = Color(3.0, 3.0, 3.0)
	create_tween().tween_property(_sprite, "self_modulate", Color.WHITE, 0.2)
	if _vida <= 0:
		_morir()

func _morir() -> void:
	_estado = Estado.MUERTO
	velocity = Vector2.ZERO
	_area_daño.set_deferred("monitoring", false)
	_cabeza.set_deferred("monitoring", false)
	$CollisionShape2D.set_deferred("disabled", true)
	derrotado.emit()
	var tween := create_tween()
	tween.tween_property(_sprite, "modulate", Color(1, 1, 1, 0), 0.8)
	tween.tween_callback(queue_free)
	get_tree().change_scene_to_file("res://escenas/menu_principal/men_pri.tscn")
