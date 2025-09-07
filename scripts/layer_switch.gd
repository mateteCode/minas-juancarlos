extends Area2D

signal change_layer()

var entryPoint := Vector2.ZERO
@onready var collision_shape_2d := $CollisionShape2D

func _ready():
	add_to_group("layer_switch")
	
func _change_layer(body):
	var changePoint: Vector2 = collision_shape_2d.shape.size / 2
	var movedDistance = entryPoint - body.global_position
	
	if abs(movedDistance.y) > changePoint.y:
		change_layer.emit()

func _on_body_entered(body):
	if body.is_in_group("player"):
		entryPoint = body.global_position
		print("Jugador entra a escalera")

func _on_body_exited(body):
	if body.is_in_group("player"):
		print("Jugador cambia de capa")
		_change_layer(body)
