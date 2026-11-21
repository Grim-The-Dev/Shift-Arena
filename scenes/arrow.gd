extends Node2D


#signal hit
var speed = 400
var damage = 20
@export var arrow_direction: Vector2 = Vector2(1, 0)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.take_damage(damage)


func _process(delta: float) -> void:
	position += arrow_direction * speed * delta 
