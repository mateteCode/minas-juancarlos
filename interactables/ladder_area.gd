class_name LadderArea extends Area2D
@onready var bridge = $".."

func _on_body_exited(body):
	if body is Player:
		if global_position.y > body.global_position.y:
			bridge.z_index = 0
			bridge.is_player_under_bridge = false
		else:
			bridge.z_index = 1
			bridge.is_player_under_bridge = true
		
