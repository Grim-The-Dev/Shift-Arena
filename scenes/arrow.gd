extends Node2D


signal hit
var speed = 400
@export var arrow_direction: Vector2 = Vector2(1, 0)

func _on_area_2d_body_entered(_body: Node2D) -> void:
	hit.emit()


func _process(delta: float) -> void:
	position += arrow_direction * speed * delta 
