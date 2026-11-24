extends Node

enum AttackType {
	Sword = 0,
	Bow = 1
}

var enemies_killed: int
var enemies_spawned: int
var current_wave: int
var wave_active: bool

func start_wave():
	var arena_timer_node = $"../Arena/EnemySpawnTimer"
	arena_timer_node.start()

#var Arrow_Direction: Vector2 = Vector2(1, 0)
