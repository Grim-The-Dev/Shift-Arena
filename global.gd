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

enum SwordDirection {
	Top = 0,
	Bottom = 1,
	Right = 2,
	Left = 3
}

var enemies_killed: int
var enemies_spawned: int
var maximum_enemies: int
var current_wave: int
var wave_active: bool
var player_exists: bool
