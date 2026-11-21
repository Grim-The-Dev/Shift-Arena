extends Node2D

var health = 20
var can_damage: bool

func _ready() -> void:
	can_damage = true


func _on_area_2d_body_entered(_body: Node2D) -> void:
	if can_damage:
		health -= 10
		can_damage = false
		$InvFrameTimer.start()


func _on_inv_frame_timer_timeout() -> void:
	can_damage = true
