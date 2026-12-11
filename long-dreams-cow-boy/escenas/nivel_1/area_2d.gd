extends Area2D
@export var jugador: CharacterBody2D
func _on_area_2d_body_entered(body: Node2D) -> void:
	morir()
