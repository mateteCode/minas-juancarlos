extends Control
@onready var wood_label = $HBoxContainer/TextureRect/Label
@onready var meat_label = $HBoxContainer/TextureRect2/Label
@onready var gold_label = $HBoxContainer/TextureRect3/Label
@onready var player = $"../.."
var inventory : Invetory

func _ready():
	wood_label.text = "0"
	meat_label.text = "0"
	gold_label.text = "0"
	if player:
		inventory = player.get_node("Inventory")
		if inventory:
			inventory.inventory_changed.connect(_on_inventory_changed)
			
func _on_inventory_changed():
	print("inventario cambio, con ", inventory.get_item_amount("wood"), "de madera" )
	wood_label.text = str(inventory.get_item_amount("wood"))
	meat_label.text = str(inventory.get_item_amount("meat"))
	gold_label.text = str(inventory.get_item_amount("gold"))
