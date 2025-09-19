extends Node2D
const ENEMY = preload("res://scenes/enemy.tscn")
@onready var player = $Objects/Player
@onready var timer_spawn_enemy = $TimerSpawnEnemy
@export var time_second_spawn_enemy = 5

#ww: Refactorizarlo para que sea un Object Pooling
func _ready():
	timer_spawn_enemy.timeout.connect(spawn_enemy)
	timer_spawn_enemy.wait_time = time_second_spawn_enemy
	#timer_spawn_enemy.start()
	Audio.play_music("main_theme")
	
func spawn_enemy():
	var enemy = ENEMY.instantiate()
	
	var random_angle = randf() * PI * 2
	var spawn_distance = randf_range(270, 300)
	var spawn_offset = Vector2(cos(random_angle), sin(random_angle)) * spawn_distance
	
	enemy.position = spawn_offset + player.position
	add_child(enemy)
