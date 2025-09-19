class_name Sheep extends CharacterBody2D
enum State {IDLE, RUN, DEATH}

@onready var sprite_animation = $AnimatedSprite2D
@onready var health_component = $HealthComponent
@onready var run_timer = $RunTimer
@onready var crazy_speed_timer = $CrazySpeedTimer
@onready var spawner = $SimpleSpawner

@export var move_speed := 100
@export var move_crazy_speed_boost:= 2.5
@export var bounces_to_idle_state := 8

var bounce_count := 0
var current_state := State.IDLE
var move_direction := Vector2.ZERO
var current_move_speed: float

func get_direction() -> Vector2:
	return [Vector2.LEFT, Vector2.RIGHT, Vector2.DOWN, Vector2.UP,
	Vector2(1, 1), Vector2(1, -1), Vector2(-1, 1), Vector2(-1, -1),
	Vector2.ZERO].pick_random().normalized()

func _ready():
	current_move_speed = move_speed
	health_component.death.connect(on_death)
	change_state(State.IDLE)

func change_state(new_state):
	current_state = new_state
	match current_state:
		State.IDLE:
			sprite_animation.play("idle")
			bounce_count = 0
			run_timer.start(randi_range(4, 8))
		State.RUN:
			sprite_animation.play("run")
		State.DEATH:
			sprite_animation.play("death")
			
func handle_run_state(delta):
	velocity = move_direction * current_move_speed
	move_and_slide()
	if get_slide_collision_count() > 0:
		bounce_count += 1
		print("Rebote número ", bounce_count)
		if bounce_count >= bounces_to_idle_state:
			change_state(State.IDLE)
			return
		move_direction = velocity.bounce(
			get_slide_collision(0).get_normal()).normalized()
	update_sheep_visuals()
	
func handle_idle_state(delta):
	velocity = velocity.move_toward(Vector2.ZERO, current_move_speed)
	move_and_slide()
			
func update_sheep_visuals():
	if move_direction.x:
		sprite_animation.flip_h = move_direction.x < 0
			
func _physics_process(delta):
	if current_state == State.IDLE:
		handle_idle_state(delta)
	else:
		handle_run_state(delta)
		

func _on_animated_sprite_2d_animation_finished():
	if current_state == State.RUN:
		change_state(State.RUN)

func on_death():
	change_state(State.DEATH)
	spawner.spawn_item()
	queue_free()

func _on_health_component_hit():
	current_move_speed = current_move_speed * move_crazy_speed_boost
	crazy_speed_timer.start(2.5)
	appy_new_direction()

func _on_run_timer_timeout():
	appy_new_direction()
	
func appy_new_direction():
	move_direction = get_direction()
	if move_direction:
		change_state(State.RUN)
	else:
		change_state(State.IDLE)

func _on_crazy_speed_timer_timeout():
	current_move_speed = move_speed
