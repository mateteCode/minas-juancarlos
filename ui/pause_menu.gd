extends Control
@onready var pause_menu = $"."

func _process(delta):
	if Input.is_action_just_pressed("escape"):
		toggle_pause()
		
func _ready():
	resume()
		
func resume():
	pause_menu.hide()
	get_tree().paused = false
	
func pause():
	pause_menu.show()
	get_tree().paused = true
	
func toggle_pause():
	if get_tree().paused:
		resume()
	else:
		pause()


func _on_resume_button_pressed():
	toggle_pause()


func _on_new_game_button_pressed():
	get_tree().reload_current_scene()


func _on_main_menu_button_pressed():
	resume()
	get_tree().change_scene_to_file("res://ui/main_menu.tscn")
