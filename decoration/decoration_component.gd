class_name DecorationComponent extends Node2D

@export_category("Variables")
@export var _textures_list: Array[String]

func _ready():
	for children in get_children():
		if children is Sprite2D:
			children.texture = load(_textures_list.pick_random())
