extends CharacterBody2D

@export var SPEED = 25000
@export var SwordScene: PackedScene
@export var BowScene: PackedScene
@export var ArrowScene: PackedScene

const LEFT_DIR = Vector2(-1.0, 0.0)
const RIGHT_DIR = Vector2(1.0, 0.0)
const UP_DIR = Vector2(0.0, -1.0)
const DOWN_DIR = Vector2(0.0, 1.0)

var current_weapon
var can_attack = true
var can_fire = true
var attack_position: Vector2
var arrow_position: Vector2
var arrow_direction: Vector2

func _ready() -> void:
	attack_position = $Markers/Right.position
	arrow_position = $ArrowFireMarkers/Right.position
	current_weapon = Global.AttackType.Sword
	arrow_direction = Vector2(1, 0)

func _physics_process(delta):
	
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * SPEED * delta
	
	if input_direction == LEFT_DIR:
		$Sprite2D.flip_h = true
		attack_position = $Markers/Left.position
		arrow_position = $ArrowFireMarkers/Left.position
		arrow_direction = Vector2(-1, 0)
	if input_direction == RIGHT_DIR:
		$Sprite2D.flip_h = false
		attack_position = $Markers/Right.position
		arrow_position = $ArrowFireMarkers/Right.position
		arrow_direction = Vector2(1, 0)
	if input_direction == UP_DIR:
		$Sprite2D.flip_v = false
		attack_position = $Markers/Up.position
		arrow_position = $ArrowFireMarkers/Up.position
		arrow_direction = Vector2(0, -1)
	if input_direction == DOWN_DIR:
		$Sprite2D.flip_v = true
		attack_position = $Markers/Down.position
		arrow_position = $ArrowFireMarkers/Down.position
		arrow_direction = Vector2(0, 1)
	
	move_and_slide()
	change_weapon()


func _input(_event: InputEvent) -> void:
	use_weapon(current_weapon)


func change_weapon():
	if Input.is_action_just_pressed("change_weapon") and can_attack:
		if current_weapon == Global.AttackType.Sword:
			current_weapon = Global.AttackType.Bow
		elif current_weapon == Global.AttackType.Bow:
			current_weapon = Global.AttackType.Sword


func use_weapon(attack_type: Global.AttackType):
	if Input.is_action_just_pressed("attack") and can_attack:
		$AttackTimer.start()
		
		if attack_type == Global.AttackType.Sword:
			var swordslash = SwordScene.instantiate()
			
			swordslash.position = attack_position
			
			#swordslash.hit.connect(do_damage)
			
			add_child(swordslash)
		
		elif attack_type == Global.AttackType.Bow and can_fire:
			can_fire = false
			$BowFireTimer.start()
			var bowfire = BowScene.instantiate()
			
			bowfire.position = attack_position
			
			add_child(bowfire)
			
			var arrowfire = ArrowScene.instantiate()
			
			#arrowfire.position = arrow_position
			arrowfire.global_position = $ArrowFireMarkers.global_position + arrow_position
			arrowfire.arrow_direction = arrow_direction
			#arrowfire.hit.connect(do_damage)
			
			get_tree().current_scene.add_child(arrowfire)
		
		can_attack = false

#
#func do_damage():
	#print("hit")

# used to remove the 
func _on_attack_timer_timeout() -> void:
	if SwordScene != null:
		get_tree().call_group("sword_slashes", "queue_free")
	if BowScene != null:
		get_tree().call_group("bows", "queue_free")
	
	can_attack = true


func change_position(pos):
	position = pos


func _on_bow_fire_timer_timeout() -> void:
	can_fire = true
