class_name Player extends CharacterBody2D

enum State {IDLE, RUN, ATTACK}

@onready var sprite_animation = $AnimatedSprite2D

@export var move_speed := 100
@export var attack_damage := 50

var current_state = State.IDLE
var move_direction = Vector2.ZERO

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
	move_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if move_direction:
		change_state(State.RUN)
		
func handle_run_state(delta):
	move_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if move_direction:
		sprite_animation.flip_h = move_direction.x < 0
	else:
		change_state(State.IDLE)
	
func handle_attack_state(delta):
	pass

# Lectura del input para el movimiento
func _process(delta):
	match current_state:
		State.IDLE:
			handle_idle_state(delta)
		State.RUN:
			handle_run_state(delta)
		State.ATTACK:
			handle_attack_state(delta)
	
# Lectura del click izquierdo del mouse
func _input(event : InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		attack()
		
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
		change_state(State.IDLE)
