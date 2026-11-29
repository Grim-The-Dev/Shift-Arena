extends Node2D


#signal hit
var speed = 1000
var damage = 20
@export var arrow_direction: Vector2 = Vector2(1, 0)
var weapon_type = Global.AttackType.Bow

const LEFT_DIR = Vector2(-1.0, 0.0)
const RIGHT_DIR = Vector2(1.0, 0.0)
const UP_DIR = Vector2(0.0, -1.0)
const DOWN_DIR = Vector2(0.0, 1.0)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.take_damage(damage, weapon_type)
		queue_free()


func _process(delta: float) -> void:
	position += arrow_direction * speed * delta 


func change_rotation():
	if arrow_direction == LEFT_DIR:
		$ArrowSprite.rotation_degrees = 225
	if arrow_direction == RIGHT_DIR:
		$ArrowSprite.rotation_degrees = 45
	if arrow_direction == UP_DIR:
		$ArrowSprite.rotation_degrees = -45
	if arrow_direction == DOWN_DIR:
		$ArrowSprite.rotation_degrees = 135


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
