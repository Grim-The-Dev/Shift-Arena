extends Node

@export var SlimeScene: PackedScene
@export var EyeBatScene: PackedScene
var no_of_waves = 3
var maximum_enemies = 4

func start_game():
	$Music.play()
	$Player.change_position($PlayerStart.position)
	Global.current_wave = 1
	Global.maximum_enemies = maximum_enemies
	$HUD.show_wave(Global.current_wave)
	get_tree().call_group("enemy", "queue_free")
	start_wave()


func start_wave():
	Global.enemies_killed = 0
	Global.enemies_spawned = 0
	Global.wave_active = true
	$EnemySpawnTimer.start()


func game_over():
	$Music.stop()
	$HUD.show_game_over(false)
	$GameOverSound.play()


func show_new_wave_text():
	if Global.current_wave <= 3:
		$HUD.show_wave(Global.current_wave)
	else:
		$HUD.show_wave(0) # When wave is done


func spawn_enemies():
	var enemy_Scene: PackedScene
	if Global.current_wave == 1:
		enemy_Scene = SlimeScene
	elif Global.current_wave == 2:
		enemy_Scene = EyeBatScene
	elif  Global.current_wave == 3:
		enemy_Scene = [ SlimeScene,  EyeBatScene ].pick_random()
	else:
		return
	
	var enemy = enemy_Scene.instantiate()
	
	var enemy_spawns = [ $EnemyMarkers/North, $EnemyMarkers/East, $EnemyMarkers/South, $EnemyMarkers/West].pick_random()
	
	enemy.position = enemy_spawns.position
	enemy.wave_done.connect(show_new_wave_text)
	
	add_child(enemy)
	
	Global.enemies_spawned += 1


#func _ready() -> void:
	#start_game()


func _process(_delta: float) -> void:
	if Global.current_wave >= 2 and Global.current_wave <= 3 and not Global.wave_active:
		start_wave()


func _on_enemy_spawn_timer_timeout() -> void:
	if Global.enemies_spawned < maximum_enemies and Global.player_exists:
		spawn_enemies()
	else:
		$EnemySpawnTimer.stop()
