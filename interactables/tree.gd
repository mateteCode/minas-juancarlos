class_name TreeInteractable extends StaticBody2D

#const WOOD_COLLECTABLE: PackedScene = preload("res://components/collectable/wood.tscn")
enum State {IDLE, HIT, DEATH}
@onready var sprite_animation = $AnimatedSprite2D
@onready var health_component = $HealthComponent
@onready var spawner = $SimpleSpawner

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
			spawner.spawn_item()
			
func _on_animated_sprite_2d_animation_finished():
	match current_state:
		State.HIT:
			change_state(State.IDLE)
			
func on_hit():
	change_state(State.HIT)
			
func on_death():
	change_state(State.DEATH)
	health_component.destroy()
