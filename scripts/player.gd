class_name Player extends CharacterBody2D

enum State {IDLE, RUN, ATTACK}

@onready var sprite_animation = $AnimatedSprite2D
@onready var area_attack = $AreaAttack
@onready var health_component = $Components/HealthComponent
@onready var win = $Camera2D/Win


@export var move_speed := 100
@export var attack_damage := 50

var current_state := State.IDLE
var move_direction := Vector2.ZERO
var enemies_in_range := []
var damageable_in_range := []

func _ready():
	health_component.death.connect(on_death)
	update_collision_layer_mask("out")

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
		area_attack.scale.x = -1 if move_direction.x < 0 else 1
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
		deal_damage_to_enemies()
		change_state(State.IDLE)

func deal_damage_to_enemies():
	if enemies_in_range.size() > 0:
		print("dañar a ", enemies_in_range.size(), " enemigos. Cada uno recibe ", attack_damage / enemies_in_range.size(), " de daño")
		var damage_amount = attack_damage / enemies_in_range.size()
		for enemy in enemies_in_range:
			if is_instance_valid(enemy):
				enemy.health_component.receive_damage(damage_amount)
	if damageable_in_range.size() > 0:
		for damageable in damageable_in_range:
			if is_instance_valid(damageable):
				damageable.receive_damage(attack_damage)
			else:
				damageable_in_range.erase(damageable)
				print("se borra componente damageable porque no es valido")
		

func _on_area_attack_body_entered(body):
	if body is Enemy:
		enemies_in_range.append(body)
	var damageable = body.find_child("HealthComponent")
	if damageable:
		damageable_in_range.append(damageable)

func _on_area_attack_body_exited(body):
	if body is Enemy:
		enemies_in_range.erase(body)
	var damageable = body.find_child("HealthComponent")
	if damageable:
		damageable_in_range.erase(damageable)
		
func on_death():
	print("GAME OVER!")
	$Camera2D/GameOver.apply_show()
	
func update_collision_layer_mask(type: String):
	if type == "in":
		set_collision_layer_value(1, false)
		set_collision_layer_value(2, true)
		
		set_collision_mask_value(1, false)
		set_collision_mask_value(2, true)
	elif type == "out":
		set_collision_layer_value(1, true)
		set_collision_layer_value(2, false)
		
		set_collision_mask_value(1, true)
		set_collision_mask_value(2, false)
		
