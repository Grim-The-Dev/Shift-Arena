extends CharacterBody2D

# Slime enemy code

var health = 20.0
var can_damage: bool

func _ready() -> void:
	add_to_group("enemy")
	can_damage = true


func take_damage(weapon_damage: float, weapon_type: Global.AttackType):
	if can_damage:
		can_damage = false
		$InvFrameTimer.start()
		if weapon_type == Global.AttackType.Sword:
			health -= weapon_damage
			if health <= 0:
				queue_free()


func _on_inv_frame_timer_timeout() -> void:
	can_damage = true
