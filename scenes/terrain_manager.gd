extends Node2D
@onready var bridge_above = $BridgeAbove
@onready var bridge_down = $BridgeDown

func _ready():
	bridge_down.enabled = true
	bridge_above.enabled = false
	for layerSwitch in get_tree().get_nodes_in_group("layer_switch"):
		print(layerSwitch.name + " conectado a la señal" )
		layerSwitch.change_layer.connect(_change_layer)

func _change_layer():
	bridge_above.enabled = not bridge_above.enabled
	bridge_down.enabled = not bridge_down.enabled
