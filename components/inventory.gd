class_name Invetory extends Node

signal inventory_changed

var items: Dictionary = {}

## Método para añadir o actualizar un ítem en el inventario
func add_item(item_data: Dictionary):
	if not item_data.has("item_name") or not item_data.has("item_amount") or not item_data.has("item_texture"):
		push_error("Error: El diccionario de item no tiene los campos requeridos.")
		return

	var item_name = item_data.get("item_name")
	if items.has(item_name):
		items[item_name]["item_amount"] += item_data.get("item_amount")
	else:
		items[item_name] = item_data
	
	print("Se añadió " + str(item_data.get("item_amount")) + " de " + item_name)
	emit_signal("inventory_changed")
	print(items)

func remove_item(item_name: String, amount: int = 1):
	if items.has(item_name):
		items[item_name]["item_amount"] -= amount
		print("Se removió " + str(amount) + " de " + item_name)
		
		if items[item_name]["item_amount"] <= 0:
			items.erase(item_name)
			print("Item " + item_name + " eliminado completamente.")
		
		emit_signal("inventory_changed")
		return true
	
	print("Error: El ítem " + item_name + " no se encontró en el inventario.")
	return false

func get_item_amount(item_name: String):
	if items.has(item_name):
		return items[item_name]["item_amount"]
	return 0

func get_all_items():
	return items.duplicate()
