extends Node

enum AttackType {
	Sword = 0,
	Bow = 1
}

enum EnemyType {
	Slime = 0,
	EyeBat = 1,
	Cyclops = 2
}

var enemies_killed: int
var enemies_spawned: int
var current_wave: int
var wave_active: bool
var player_exists: bool
