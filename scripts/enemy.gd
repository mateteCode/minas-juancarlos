class_name Enemy extends CharacterBody2D

enum State {IDLE, RUN, ATTACK}

@onready var sprite_animation = $AnimatedSprite2D
@onready var player = $"../../Player"
@onready var area_attack = $AreaAttack
@onready var health_component = $Components/HealthComponent

@export var move_speed := 50
@export var attack_damage := 10
@export var attack_delay := 5
@export var detection_range :=150

var current_state := State.IDLE
var move_direction := Vector2.ZERO
var is_player_in_attack_range := false
var last_attack_time := 0.0

func _ready():
	health_component.death.connect(on_death)

func change_state(new_state):
	current_state = new_state
	match current_state:
		State.IDLE:
			sprite_animation.play("idle")
		State.RUN:
			sprite_animation.play("run")
		State.ATTACK:
			sprite_animation.play("attack")
			
func handle_idle_state(delta):
	if player:
		if global_position.distance_to(player.global_position) < detection_range:
			change_state(State.RUN)
		update_enemy_visuals()

func handle_run_state(delta):
	if player:
		if is_player_in_attack_range and Time.get_ticks_msec() > last_attack_time + (attack_delay * 1000):
			attack()
		elif global_position.distance_to(player.global_position) > detection_range * 1.25:
			change_state(State.IDLE)
		update_enemy_visuals()
	
func handle_attack_state(delta):
	if player:
		update_enemy_visuals()
			
func update_enemy_visuals():
	move_direction = (player.position - position).normalized()
	if move_direction.x:
		sprite_animation.flip_h = move_direction.x < 0
		area_attack.scale.x = -1 if move_direction.x < 0 else 1
	
func _process(delta):
	match current_state:
		State.IDLE:
			handle_idle_state(delta)
		State.RUN:
			handle_run_state(delta)
		State.ATTACK:
			handle_attack_state(delta)
			
func _physics_process(delta):
	if current_state == State.ATTACK or current_state == State.IDLE:
		velocity = velocity.move_toward(Vector2.ZERO, move_speed)
	else:
		velocity = move_direction * move_speed
	move_and_slide()
	
func attack():
	change_state(State.ATTACK)

func _on_animated_sprite_2d_animation_finished():
	if current_state == State.ATTACK:
		last_attack_time = Time.get_ticks_msec()
		if is_player_in_attack_range:
			player.health_component.receive_damage(attack_damage)
		change_state(State.IDLE)

# El player entra en la zona de ataque
func _on_area_attack_body_entered(body):
	if body is Player:
		is_player_in_attack_range = true
		attack()

func _on_area_attack_body_exited(body):
	is_player_in_attack_range = false

func on_death():
	queue_free()
