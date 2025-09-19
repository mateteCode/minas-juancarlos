extends Node
@onready var player = $"../Objects/Player"

var inventory : Invetory

func _ready():
	if player:
		inventory = player.get_node("Inventory")
		if inventory:
			inventory.inventory_changed.connect(_on_inventory_changed)
			
func _on_inventory_changed():
	if inventory:
		if inventory.get_item_amount("gold") >= 18:
			player.win.apply_show()
