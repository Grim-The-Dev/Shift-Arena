extends CharacterBody2D

# Slime enemy code

var health = 20.0
var can_damage: bool
@export var SPEED = 10000
var player_node: Node
var arena_node: Node

func _ready() -> void:
	add_to_group("enemy")
	can_damage = true
	player_node = $"../Player"


func _physics_process(delta: float) -> void:
	var player_pos = player_node.position
	var target_pos = (player_pos - position).normalized()
	velocity = target_pos * SPEED * delta
	#look_at(target_pos)
	move_and_slide()


func take_damage(weapon_damage: float, weapon_type: Global.AttackType):
	if can_damage:
		can_damage = false
		$InvFrameTimer.start()
		if weapon_type == Global.AttackType.Sword:
			health -= weapon_damage
			if health <= 0:
				queue_free()
				Global.enemies_killed += 1
				if Global.enemies_killed == Global.enemies_spawned:
					Global.current_wave += 1
					Global.wave_active = false


func _on_inv_frame_timer_timeout() -> void:
	can_damage = true
