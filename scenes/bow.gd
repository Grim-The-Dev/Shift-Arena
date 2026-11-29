extends Node2D

const LEFT_DIR = Vector2(-1.0, 0.0)
const RIGHT_DIR = Vector2(1.0, 0.0)
const UP_DIR = Vector2(0.0, -1.0)
const DOWN_DIR = Vector2(0.0, 1.0)


func change_direction(bow_direction: Vector2):
	if bow_direction == LEFT_DIR:
		$Sprite2D.rotation_degrees = 225
	if bow_direction == RIGHT_DIR:
		$Sprite2D.rotation_degrees = 45
	if bow_direction == UP_DIR:
		$Sprite2D.rotation_degrees = -45
	if bow_direction == DOWN_DIR:
		$Sprite2D.rotation_degrees = 135
