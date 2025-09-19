extends Control
@onready var animation = $AnimationPlayer

func _ready():
	animation.play("fade_out")

func _on_animation_player_animation_finished(anim_name):
	if anim_name == "fade_out":
		animation.play("fade_in")
	elif anim_name == "fade_in":
		print("termino fade in")
		get_tree().change_scene_to_file("res://ui/main_menu.tscn")
