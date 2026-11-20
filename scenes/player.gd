extends CharacterBody2D

@export var speed = 6000
const LEFT_DIR = Vector2(-1.0, 0.0)
const RIGHT_DIR = Vector2(1.0, 0.0)
const UP_DIR = Vector2(0.0, -1.0)
const DOWN_DIR = Vector2(0.0, 1.0)


func _ready() -> void:
	$SwordSlash.visible = false
	$SwordSlash/Area2D/CollisionShape2D.disabled = true


func _physics_process(delta):
	
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed * delta
	
	if input_direction == LEFT_DIR:
		$Sprite2D.flip_h = true
		$SwordSlash.position = Vector2(-27.0, 0.0)
	if input_direction == RIGHT_DIR:
		$Sprite2D.flip_h = false
		$SwordSlash.position = Vector2(27.0, 0.0)
	if input_direction == UP_DIR:
		$Sprite2D.flip_v = false
		$SwordSlash.position = Vector2(0.0, -37.0)
	if input_direction == DOWN_DIR:
		$Sprite2D.flip_v = true
		$SwordSlash.position = Vector2(0.0, 37.0)
	
	move_and_slide()
	use_weapon()


func use_weapon():
	if Input.is_action_just_pressed("attack"):
		$SlashTimer.start()
		$SwordSlash.visible = true
		$SwordSlash/Area2D/CollisionShape2D.disabled = false
	


func _on_area_2d_body_entered(_body: Node2D) -> void:
	print("entered")


func _on_slash_timer_timeout() -> void:
	$SwordSlash.visible = false
	$SwordSlash/Area2D/CollisionShape2D.disabled = true
