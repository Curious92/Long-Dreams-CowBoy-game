extends CharacterBody2D
signal personaje_muerto
@export var animacion: AnimatedSprite2D
@export var area_2d: Area2D
@export var qte: Node
@export var empuje := 125.0
@export var vel_max := 150.0
var _velocidad := 100.0
var _velocidad_salto := -325.0
var _muerto: bool


func _ready() -> void:
	add_to_group("personajes")

func _physics_process(delta: float) -> void:
	if _muerto:
		return
	if global_position.y > 400.0: morir()
	#empuje de cajas
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collision_crate = collision.get_collider()
		if collision_crate.is_in_group("Cajas") and abs(collision_crate.get_linear_velocity().x) < vel_max:
			collision_crate.apply_central_impulse(collision.get_normal() * -empuje)
	#gravedad
	velocity += get_gravity() * delta
	#salto
	if Input.is_action_just_pressed("saltar") and is_on_floor() and not qte._activo:
		salto()

	#movimiento
	if Input.is_action_pressed("derecha"):
		velocity.x = _velocidad
		animacion.flip_h = true
	elif Input.is_action_pressed("izquierda"):
		velocity.x = -_velocidad
		animacion.flip_h = false
	else:
		velocity.x = 0
	if !is_on_floor():
		pass
	elif velocity.x != 0:
		animacion.play("caminar")
	else:
		animacion.play("quieto")
	move_and_slide()


func salto() -> void:
	qte.iniciar()
	var exito: bool = await qte.terminado
	if exito and not _muerto:
		velocity.y = _velocidad_salto

func morir() -> void:
	if _muerto:
		return
	_muerto = true
	qte.cancelar()
	animacion.stop()
	personaje_muerto.emit()

func _on_area_2d_body_entered(_body: Node2D) -> void:
	morir()
