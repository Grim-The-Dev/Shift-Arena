extends Node

@export var SlimeScene: PackedScene
@export var EyeBatScene: PackedScene
var no_of_waves = 3
var maximum_enemies = 2
var current_wave

func start_game():
	$Player.change_position($PlayerStart.position)
	current_wave = 1
	Global.enemies_killed = 0
	Global.enemies_spawned = 0
	start_waves()


func start_waves():
	$EnemySpawnTimer.start()


func spawn_enemies():
	var enemy_Scene: PackedScene
	if current_wave == 1:
		enemy_Scene = SlimeScene
	elif current_wave == 2:
		enemy_Scene = EyeBatScene
	elif  current_wave == 3:
		enemy_Scene = [ SlimeScene,  EyeBatScene ].pick_random()
	else:
		return
	
	var enemy = enemy_Scene.instantiate()
	
	var enemy_spawns = [ $EnemyMarkers/North, $EnemyMarkers/East, $EnemyMarkers/South, $EnemyMarkers/West].pick_random()
	
	enemy.position = enemy_spawns.position
	
	add_child(enemy)
	
	Global.enemies_spawned += 1


func _ready() -> void:
	start_game()


func _on_enemy_spawn_timer_timeout() -> void:
	if Global.enemies_spawned < maximum_enemies:
		spawn_enemies()
	else:
		$EnemySpawnTimer.stop()
