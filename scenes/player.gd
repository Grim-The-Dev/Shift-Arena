extends CharacterBody2D

@export var SPEED = 25000
@export var SwordScene: PackedScene
@export var BowScene: PackedScene
@export var ArrowScene: PackedScene

const LEFT_DIR = Vector2(-1.0, 0.0)
const RIGHT_DIR = Vector2(1.0, 0.0)
const UP_DIR = Vector2(0.0, -1.0)
const DOWN_DIR = Vector2(0.0, 1.0)

var health: float = 100.00
var current_weapon
var can_attack = true
var can_fire = true
var can_damage = true
var attack_position: Vector2
var arrow_position: Vector2
var arrow_direction: Vector2

signal game_over

func _ready() -> void:
	add_to_group("player")
	attack_position = $Markers/Right.position
	arrow_position = $ArrowFireMarkers/Right.position
	current_weapon = Global.AttackType.Sword
	arrow_direction = Vector2(1, 0)
	Global.player_exists = true

func _physics_process(delta):
	
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * SPEED * delta
	
	if velocity != Vector2.ZERO:
		$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("idle")
	
	if input_direction == LEFT_DIR:
		$AnimatedSprite2D.flip_h = true
		attack_position = $Markers/Left.position
		arrow_position = $ArrowFireMarkers/Left.position
		arrow_direction = LEFT_DIR
		$CrossHair.position = $Markers/Left.position
	if input_direction == RIGHT_DIR:
		$AnimatedSprite2D.flip_h = false
		attack_position = $Markers/Right.position
		arrow_position = $ArrowFireMarkers/Right.position
		arrow_direction = RIGHT_DIR
		$CrossHair.position = $Markers/Right.position
	if input_direction == UP_DIR:
		#$AnimatedSprite2D.flip_v = false
		attack_position = $Markers/Up.position
		arrow_position = $ArrowFireMarkers/Up.position
		arrow_direction = UP_DIR
		$CrossHair.position = $Markers/Up.position
	if input_direction == DOWN_DIR:
		#$AnimatedSprite2D.flip_v = true
		attack_position = $Markers/Down.position
		arrow_position = $ArrowFireMarkers/Down.position
		arrow_direction = DOWN_DIR
		$CrossHair.position = $Markers/Down.position
	
	move_and_slide()
	change_weapon()


func _input(_event: InputEvent) -> void:
	use_weapon(current_weapon)


func change_weapon():
	if Input.is_action_just_pressed("change_weapon") and can_attack:
		$ChangeWeapon.play()
		if current_weapon == Global.AttackType.Sword:
			current_weapon = Global.AttackType.Bow
		elif current_weapon == Global.AttackType.Bow:
			current_weapon = Global.AttackType.Sword


func use_weapon(attack_type: Global.AttackType):
	if Input.is_action_just_pressed("attack") and can_attack:
		$AttackTimer.start()
		
		$AttackSound.play()
		
		if attack_type == Global.AttackType.Sword:
			var swordslash = SwordScene.instantiate()
			
			swordslash.position = attack_position
			
			if attack_position == $Markers/Left.position:
				swordslash.change_sword_direction(Global.SwordDirection.Left)
			if attack_position == $Markers/Right.position:
				swordslash.change_sword_direction(Global.SwordDirection.Right)
			if attack_position == $Markers/Up.position:
				swordslash.change_sword_direction(Global.SwordDirection.Top)
			if attack_position == $Markers/Down.position:
				swordslash.change_sword_direction(Global.SwordDirection.Bottom)
			
			#swordslash.hit.connect(do_damage)
			
			add_child(swordslash)
		
		elif attack_type == Global.AttackType.Bow and can_fire:
			can_fire = false
			$BowFireTimer.start()
			var bowfire = BowScene.instantiate()
			
			bowfire.position = attack_position
			bowfire.change_direction(arrow_direction)
			
			add_child(bowfire)
			
			var arrowfire = ArrowScene.instantiate()
			
			#arrowfire.position = arrow_position
			arrowfire.global_position = $ArrowFireMarkers.global_position + arrow_position
			arrowfire.arrow_direction = arrow_direction
			arrowfire.change_rotation()
			#arrowfire.hit.connect(do_damage)
			
			get_tree().current_scene.add_child(arrowfire)
		
		can_attack = false

#
#func do_damage():
	#print("hit")


# used to remove the weapon
func _on_attack_timer_timeout() -> void:
	if SwordScene != null:
		get_tree().call_group("sword_slashes", "queue_free")
	if BowScene != null:
		get_tree().call_group("bows", "queue_free")
	
	can_attack = true


func change_position(pos):
	position = pos
	health = 100.0
	self.show()
	Global.player_exists = true


func _on_bow_fire_timer_timeout() -> void:
	can_fire = true


func take_damage(damage: float, enemy_pos: Vector2):
	if can_damage:
		can_damage = false
		$InvFrameTimer.start()
		
		#$CollisionShape2D.disabled = true
		
		$DamagedSound.play()
		health -= damage
		
		#position += (position - enemy_pos) * 1.5
		var knockback = (position - enemy_pos) * 1.5
		move_and_collide(knockback)
		
		if health <= 0:
			Global.player_exists = false
			hide()
			game_over.emit()


func _on_inv_frame_timer_timeout() -> void:
	can_damage = true
	#$CollisionShape2D.disabled = false
