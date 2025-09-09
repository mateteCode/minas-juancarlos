class_name CollectableComponent extends Area2D

func _ready():
	print("objeto instanciado")

func _on_body_entered(body):
	print(body)
	var inventory = body.find_child("Inventory")
	if inventory:
		inventory.add_item({
			"item_name": "wood",
			"item_amount": 1,
			"item_texture" : "res://art/Tiny Swords (Update 010)/Resources/Resources/W_Idle.png"
		})
		queue_free()	
