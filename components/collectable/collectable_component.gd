class_name CollectableComponent extends Area2D

@export var item_name: String
@export var item_amount := 1
@export var item_texture: String

func _ready():
	print("objeto instanciado")

func _on_body_entered(body):
	print(body)
	var inventory = body.find_child("Inventory")
	if inventory:
		inventory.add_item({
			"item_name": item_name,
			"item_amount": item_amount,
			"item_texture" : item_texture
		})
		queue_free()	
