class_name MainMenuButton extends TextureButton
@onready var label = $CenterContainer/Label
@onready var container = $CenterContainer
@export var text: String

var normal_container_position : Vector2

func _ready():
	if text:
		label.text = text
	print("Se cambio el texto a ", label)
	normal_container_position = container.position

func _on_button_down():
	container.position  = normal_container_position  + Vector2(0, 5)

func _on_button_up():
	container.position  = normal_container_position
