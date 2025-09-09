class_name TreeInteractable extends StaticBody2D

const WOOD_COLLECTABLE: PackedScene = preload("res://components/collectable/wood.tscn")
enum State {IDLE, HIT, DEATH}
@onready var sprite_animation = $AnimatedSprite2D
@onready var health_component = $HealthComponent

@export var min_wood := 1
@export var max_wood := 3

var current_state := State.IDLE

func _ready():
	health_component.death.connect(on_death)

func change_state(new_state):
	current_state = new_state
	match current_state:
		State.IDLE:
			sprite_animation.play("idle")
		State.HIT:
			sprite_animation.play("hit")
		State.DEATH:
			sprite_animation.play("death")
			spawn_wood()
			
func _on_animated_sprite_2d_animation_finished():
	match current_state:
		State.HIT:
			change_state(State.IDLE)
			
func on_hit():
	change_state(State.HIT)
			
func on_death():
	change_state(State.DEATH)
	health_component.destroy()
	
func spawn_wood():
	var wood_amount = randi_range(min_wood, max_wood)
	print("Se van a spwnear ", wood_amount, " maderas")
	print("arbol en ", global_position)
	for i in wood_amount:
		var wood := WOOD_COLLECTABLE.instantiate()
		wood.global_position = global_position + Vector2(randi_range(-32, 32), randi_range(-32, 32))
		print(wood.global_position)
		get_tree().root.call_deferred("add_child", wood)
		#get_tree().current_scene.add_child(wood)
		#self.add_child(wood)
	
