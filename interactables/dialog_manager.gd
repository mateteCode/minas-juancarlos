class_name DialogManager extends Node

# Ruta a la escena del cuadro de diálogo. Asegúrate de que esta ruta sea correcta.
const DIALOG_BOX_SCENE = preload("res://ui/text_box.tscn")

var dialog_box_instance = null

func _show_text_box(text_to_display: String):
	# Si ya existe una instancia de cuadro de diálogo, la elimina antes de crear una nueva.
	if is_instance_valid(dialog_box_instance):
		dialog_box_instance.queue_free()
	
	dialog_box_instance = DIALOG_BOX_SCENE.instantiate()
	add_child(dialog_box_instance)
	get_tree().root.add_child(dialog_box_instance)
	dialog_box_instance.display_text(text_to_display)

func _hide_text_box():
	if is_instance_valid(dialog_box_instance):
		dialog_box_instance.queue_free()
		dialog_box_instance = null
