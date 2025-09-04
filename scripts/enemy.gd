class_name Enemy extends CharacterBody2D

enum State {RUN, ATTACK}

@onready var sprite_animation = $AnimatedSprite2D
@onready var player = $"../Player"

@export var move_speed := 50
@export var attack_damage := 10
@export var attack_range := 25.0

var current_state = State.RUN
var move_direction = Vector2.ZERO

func change_state(new_state):
	current_state = new_state
	match current_state:
		State.RUN:
			sprite_animation.play("run")
		State.ATTACK:
			sprite_animation.play("attack")

func handle_run_state(delta):
	if player:
		if position.distance_to(player.position) <= attack_range:
			change_state(State.ATTACK)
		else:
			update_enemy_visuals()
	
func handle_attack_state(delta):
	if player:
		update_enemy_visuals()
			
func update_enemy_visuals():
	move_direction = (player.position - position).normalized()
	if move_direction.x:
		sprite_animation.flip_h = move_direction.x < 0
	
func _process(delta):
	match current_state:
		State.RUN:
			handle_run_state(delta)
		State.ATTACK:
			handle_attack_state(delta)
			
func _physics_process(delta):
	if current_state == State.ATTACK:
		velocity = velocity.move_toward(Vector2.ZERO, move_speed)
	else:
		velocity = move_direction * move_speed
	move_and_slide()
	
func attack():
	change_state(State.ATTACK)

func _on_animated_sprite_2d_animation_finished():
	if current_state == State.ATTACK:
		change_state(State.RUN)
