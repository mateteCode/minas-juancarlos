extends Control

func _ready():
	Audio.play_music("main_theme")

func _on_new_game_pressed():
	get_tree().change_scene_to_file("res://scenes/world.tscn")
	
func _on_setting_pressed():
	pass # Replace with function body.
	
func _on_credits_pressed():
	pass # Replace with function body.
	
func _on_exit_pressed():
	get_tree().quit()


func _on_how_play_button_pressed():
	get_tree().change_scene_to_file("res://ui/how_to_play.tscn")
