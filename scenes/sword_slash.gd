extends Node2D

signal hit

func _on_area_2d_body_entered(_body: Node2D) -> void:
	hit.emit()
