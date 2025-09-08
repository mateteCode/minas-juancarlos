class_name DecorationSign extends DecorationComponent

func _ready():
	var sign_texture = _textures_list.pick_random()
	if sign_texture == "res://art/Tiny Swords (Update 010)/Deco/18.png":
		$Texture1.position = Vector2(32, -32)
	$Texture1.texture = load(sign_texture)
