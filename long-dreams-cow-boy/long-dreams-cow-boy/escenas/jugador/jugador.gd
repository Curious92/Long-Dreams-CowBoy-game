extends CharacterBody2D
signal personaje_muerto
@export var animacion: AnimatedSprite2D
@export var area_2d: Area2D
@export var qte: Node
var _velocidad := 100.0
var _velocidad_salto := -300.0
var _muerto: bool
var _qte_activo := false

func _ready() -> void:
	add_to_group("personajes")
	area_2d.body_entered.connect(_on_area_2d_body_entered)

func _physics_process(delta: float) -> void:
	if _muerto:
		return
	#gravedad
	velocity += get_gravity() * delta
	#salto
	if Input.is_action_just_pressed("saltar") and is_on_floor() and not _qte_activo:
		_intentar_salto()

	#movimiento
	if Input.is_action_pressed("derecha"):
		velocity.x = _velocidad
		animacion.flip_h = true
	elif Input.is_action_pressed("izquierda"):
		velocity.x = -_velocidad
		animacion.flip_h = false
	else:
		velocity.x = 0
	move_and_slide()
	if !is_on_floor():
		pass
	elif velocity.x != 0:
		animacion.play("caminar")
	else:
		animacion.play("quieto")

func _intentar_salto() -> void:
	_qte_activo = true
	qte.iniciar()
	var exito: bool = await qte.terminado
	_qte_activo = false
	if exito and not _muerto and is_on_floor():
		velocity.y = _velocidad_salto

func _on_area_2d_body_entered(body: Node2D) -> void:
	if _muerto:
		return
	_muerto = true
	qte.cancelar()
	animacion.stop()
	personaje_muerto.emit()
