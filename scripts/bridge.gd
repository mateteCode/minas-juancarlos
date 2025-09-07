class_name BridgeArea extends TileMapLayer
@onready var bridge_area = $BridgeArea

var is_player_under_bridge := true

func _ready():
	z_index = 1

func _on_body_entered(body):
	if body is Player and not is_player_under_bridge:
		print("El jugador entro en zona  de puente")
		body.update_collision_layer_mask("in")

func _on_body_exited(body):
	if body is Player:
		print("El jugador salio de la zona  de puente")
		body.update_collision_layer_mask("out")
