extends Node2D

#signal hit
var damage = 20
var weapon_type = Global.AttackType.Sword


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.take_damage(damage, weapon_type)


func change_sword_direction(sword_direction: Global.SwordDirection):
	if sword_direction == Global.SwordDirection.Top:
		$AnimatedSprite2D.play("top")
		$AnimatedSprite2D.flip_v = false
		$Area2D/CollisionShape2D.shape.size = Vector2(34.0, 60.0)
	if sword_direction == Global.SwordDirection.Bottom:
		$AnimatedSprite2D.play("top")
		$AnimatedSprite2D.flip_v = true
		$Area2D/CollisionShape2D.shape.size = Vector2(34.0, 60.0)
	if sword_direction == Global.SwordDirection.Right:
		$AnimatedSprite2D.play("right")
		$AnimatedSprite2D.flip_h = false
		$Area2D/CollisionShape2D.shape.size = Vector2(84.0, 30.0)
	if sword_direction == Global.SwordDirection.Left:
		$AnimatedSprite2D.play("right")
		$AnimatedSprite2D.flip_h = true
		$Area2D/CollisionShape2D.shape.size = Vector2(84.0, 30.0)
