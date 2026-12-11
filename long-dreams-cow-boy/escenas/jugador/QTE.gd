
extends Control

signal terminado(exito: bool)

@export var textura_izquierda: Texture2D
@export var textura_derecha: Texture2D
@export var escala_sprites := 1.0

@export var tiempo_limite := 2.5
@export var margen := 80.0
@export var distancia_minima := 200.0

var posiciones := [Vector2.ZERO, Vector2.ZERO]
var destinos := [Vector2.ZERO, Vector2.ZERO]
var colocadas := [false, false]

var tiempo := 0.0
var _activo := false
var arrastrando := -1

func _ready():
	hide()
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func iniciar():
	if _activo:
		return

	var pantalla = get_viewport_rect().size
	var mitad = pantalla.x / 2

	# Crear destinos
	for i in 2:
		colocadas[i] = false

		var min_x = margen if i == 0 else mitad
		var max_x = mitad if i == 0 else pantalla.x - margen

		destinos[i] = Vector2(
			randf_range(min_x, max_x),
			randf_range(margen, pantalla.y - margen)
		)

	# Crear posiciones iniciales
	for i in 2:
		posiciones[i] = Vector2(
			randf_range(margen, pantalla.x - margen),
			randf_range(margen, pantalla.y - margen)
		)

		tiempo = tiempo_limite
		arrastrando = -1
		_activo = true
		show()

func _process(delta):
	if not _activo:
		return

	tiempo -= delta

	if tiempo <= 0:
		_finalizar(false)

	queue_redraw()

func _input(event):
	if not _activo:
		return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				for i in 2:
					if not colocadas[i] and posiciones[i].distance_to(event.position) < _radio(i):
						arrastrando = i
						break
			else:
				arrastrando = -1

	if event is InputEventMouseMotion and arrastrando != -1:
		posiciones[arrastrando] = event.position

		if posiciones[arrastrando].distance_to(destinos[arrastrando]) < _radio(arrastrando):
			posiciones[arrastrando] = destinos[arrastrando]
			colocadas[arrastrando] = true
			arrastrando = -1

			if colocadas[0] and colocadas[1]:
				_finalizar(true)

		queue_redraw()

func _radio(i):
	var textura = textura_izquierda if i == 0 else textura_derecha

	if textura:
		return maxf(textura.get_width(), textura.get_height()) * escala_sprites / 2

	return 28.0

func _finalizar(exito):
	_activo = false
	arrastrando = -1
	hide()
	terminado.emit(exito)

func cancelar():
	if _activo:
		_finalizar(false)

func _draw():
	if not _activo:
		return

	for i in 2:
		var textura = textura_izquierda if i == 0 else textura_derecha

		if textura:
			var tam = textura.get_size() * escala_sprites

			# Destino
			draw_texture_rect(
				textura,
				Rect2(destinos[i] - tam / 2, tam),
				false,
				Color(1, 1, 1, 0.35)
			)

			# Sprite
			draw_texture_rect(
				textura,
				Rect2(posiciones[i] - tam / 2, tam),
				false
			)

	# Barra de tiempo
	var ancho = size.x * tiempo / tiempo_limite
	draw_rect(Rect2(0, 0, ancho, 8), Color.WHITE)
