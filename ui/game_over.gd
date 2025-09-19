extends Control
@onready var game_over = $"."

func _ready():
	apply_hide()

#func n_otification(what):
	#if what == NOTIFICATION_VISIBILITY_CHANGED:
		#if is_visible_in_tree():
			#print("El nodo ha sido mostrado!")
			#get_tree().paused = true
		#else:
			#print("El nodo ha sido ocultado!")
			#get_tree().paused = false
		
func apply_hide():
	get_tree().paused = false
	game_over.hide()
	
func apply_show():
	get_tree().paused = true
	game_over.show()
	

func _on_main_menu_button_pressed():
	print("boton main menu presionado")
	apply_hide()
	get_tree().change_scene_to_file("res://ui/main_menu.tscn")

func _on_play_again_button_pressed():
	print("boton play again presionado")
	apply_hide()
	get_tree().reload_current_scene()
