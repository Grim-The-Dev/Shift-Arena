extends Node


var enemy_spawns = [ $EnemyMarkers/North.position, $EnemyMarkers/East.position, $EnemyMarkers/South.position, $EnemyMarkers/West.position]


func start_game():
	$Player.change_position($PlayerStart.position)


#func spawn_enemies():



func _ready() -> void:
	start_game()
