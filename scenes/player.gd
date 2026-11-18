extends CharacterBody2D

@export var speed = 400
const LEFT_DIR = Vector2(-1.0, 0.0)
const RIGHT_DIR = Vector2(1.0, 0.0)
const UP_DIR = Vector2(0.0, -1.0)
const DOWN_DIR = Vector2(0.0, 1.0)

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	
	if input_direction == LEFT_DIR:
		$Sprite2D.flip_h = true
	if input_direction == RIGHT_DIR:
		$Sprite2D.flip_h = false
	if input_direction == UP_DIR:
		$Sprite2D.flip_v = false
	if input_direction == DOWN_DIR:
		$Sprite2D.flip_v = true

func _physics_process(_delta):
	get_input()
	move_and_slide()
