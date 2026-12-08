class_name QTEArrastre
extends Control

signal terminado(exito: bool)

@export var radio := 28.0
@export var tiempo_limite := 1.5
@export var margen := 80.0
@export var distancia_minima := 250.0

var _activo := false
var _arrastrando := false
var _pos_circulo: Vector2
var _pos_meta: Vector2
var _tiempo_restante := 0.0

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	hide()

func iniciar() -> void:
	if _activo:
		return
	var tam := get_viewport_rect().size
	_pos_circulo = _punto_aleatorio(tam)
	for i in 20:
		_pos_meta = _punto_aleatorio(tam)
		if _pos_circulo.distance_to(_pos_meta) >= distancia_minima:
			break
	_tiempo_restante = tiempo_limite
	_arrastrando = false
	_activo = true
	show()

func cancelar() -> void:
	if _activo:
		_terminar(false)

func _punto_aleatorio(tam: Vector2) -> Vector2:
	return Vector2(
		randf_range(margen, tam.x - margen),
		randf_range(margen, tam.y - margen)
	)

func _process(delta: float) -> void:
	if not _activo:
		return
	_tiempo_restante -= delta
	if _tiempo_restante <= 0.0:
		_terminar(false)
		return
	queue_redraw()

func _input(event: InputEvent) -> void:
	if not _activo:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and event.position.distance_to(_pos_circulo) <= radio:
			_arrastrando = true
		elif not event.pressed:
			_arrastrando = false
	elif event is InputEventMouseMotion and _arrastrando:
		_pos_circulo = event.position
		if _pos_circulo.distance_to(_pos_meta) <= radio:
			_terminar(true)
		else:
			queue_redraw()

func _terminar(exito: bool) -> void:
	_activo = false
	_arrastrando = false
	hide()
	terminado.emit(exito)

func _draw() -> void:
	if not _activo:
		return
	draw_arc(_pos_meta, radio, 0.0, TAU, 48, Color.WHITE, 4.0)           # destino
	draw_circle(_pos_circulo, radio, Color(1.0, 0.8, 0.2))               # círculo a arrastrar
	var ancho := get_viewport_rect().size.x * (_tiempo_restante / tiempo_limite)
	draw_rect(Rect2(0, 0, ancho, 8), Color.WHITE)                         # barra de tiempo
