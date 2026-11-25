extends Node2D

#signal hit
var damage = 20
var weapon_type = Global.AttackType.Sword

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.take_damage(damage, weapon_type)
