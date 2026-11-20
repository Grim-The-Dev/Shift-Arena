extends CharacterBody2D

@export var SPEED = 6000
@export var SwordScene: PackedScene
@export var BowScene: PackedScene

const LEFT_DIR = Vector2(-1.0, 0.0)
const RIGHT_DIR = Vector2(1.0, 0.0)
const UP_DIR = Vector2(0.0, -1.0)
const DOWN_DIR = Vector2(0.0, 1.0)

var can_attack = true
var attack_position: Vector2

func _ready() -> void:
	attack_position = $Markers/Right.position

func _physics_process(delta):
	
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * SPEED * delta
	
	if input_direction == LEFT_DIR:
		$Sprite2D.flip_h = true
		attack_position = $Markers/Left.position
	if input_direction == RIGHT_DIR:
		$Sprite2D.flip_h = false
		attack_position = $Markers/Right.position
	if input_direction == UP_DIR:
		$Sprite2D.flip_v = false
		attack_position = $Markers/Up.position
	if input_direction == DOWN_DIR:
		$Sprite2D.flip_v = true
		attack_position = $Markers/Down.position
	
	move_and_slide()
	use_weapon(Global.AttackType.Sword)


func use_weapon(attack_type: Global.AttackType):
	if Input.is_action_just_pressed("attack") and can_attack:
		$AttackTimer.start()
		
		if attack_type == Global.AttackType.Sword:
			var swordslash = SwordScene.instantiate()
			
			swordslash.position = attack_position
			
			swordslash.hit.connect(do_damage)
			
			add_child(swordslash)
		
		can_attack = false


func do_damage():
	print("hit")


func _on_attack_timer_timeout() -> void:
	if SwordScene != null:
		get_tree().call_group("sword_slashes", "queue_free")
	
	can_attack = true
