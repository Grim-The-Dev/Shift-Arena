extends CharacterBody2D

# Slime enemy code

var health = 20.0
var can_damage: bool
var damage = 10
@export var SPEED = 9000
var player_node: Node
var arena_node: Node
var animated_sprite: AnimatedSprite2D

signal wave_done

func _ready() -> void:
	add_to_group("enemy")
	can_damage = true
	animated_sprite = $AnimatedSprite2D
	if Global.player_exists:
		player_node = $"../Player"


func _physics_process(delta: float) -> void:
	if Global.player_exists:
		var player_pos = player_node.position
		var target_pos = (player_pos - position).normalized()
		
		velocity = target_pos * SPEED * delta
		
		#if velocity > Vector2.ZERO:
		animated_sprite.play("walk")
		if player_pos.x < position.x:
			animated_sprite.flip_h = true
		else:
			animated_sprite.flip_h = false
		
		#look_at(target_pos)
		move_and_slide()


func take_damage(weapon_damage: float, weapon_type: Global.AttackType):
	if can_damage:
		can_damage = false
		$InvFrameTimer.start()
		if weapon_type == Global.AttackType.Sword:
			health -= weapon_damage
			position += (position - player_node.position)
			if health <= 0:
				$DeathSound.play()
				queue_free()
				Global.enemies_killed += 1
				if Global.enemies_killed == Global.enemies_spawned:
					Global.current_wave += 1
					Global.wave_active = false
					wave_done.emit()


func _on_inv_frame_timer_timeout() -> void:
	can_damage = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.take_damage(damage, position)
		position += (position - player_node.position) / 2
		SPEED -= 1000
	
