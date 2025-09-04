class_name Player extends CharacterBody2D

enum State {IDLE, RUN, ATTACK}

@onready var sprite_animation = $AnimatedSprite2D

@export var move_speed := 100
@export var attack_damage := 50

var is_attack := false
var current_state = State.IDLE
var move_direction = Vector2.ZERO

# Lectura del input para el movimiento
func _process(delta):
	if !is_attack:
		move_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		if move_direction:
			if sprite_animation.animation != "run":
				sprite_animation.play("run")
			if move_direction.x:
				sprite_animation.flip_h = move_direction.x < 0
		elif sprite_animation.animation != "idle":
			sprite_animation.play("idle")
	
# Lectura del click izquierdo del mouse
func _input(event : InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		attack()
		
func _physics_process(delta):
	if !is_attack and move_direction:
		velocity = move_direction * move_speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, move_speed)
	move_and_slide()
		
func attack():
	sprite_animation.play("attack")
	is_attack = true

func _on_animated_sprite_2d_animation_finished():
	if sprite_animation.animation == "attack":
		is_attack = false
	# sprite_animation.play("idle")
