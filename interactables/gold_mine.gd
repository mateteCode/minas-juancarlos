class_name GoldMine extends StaticBody2D

@onready var sprite = $Sprite2D
@onready var gold_spawner_timer = $Timer
@onready var spawn_timer = $SpawnTimer
@onready var spawner = $SimpleSpawner


var character: Player = null

enum State {INACTIVE, ACTIVE, PRODUCTION}
var current_state: State

var gold_capacity: int
var gold_total_count := 0

var mine_data := {
	State.INACTIVE: {
		"texture": "res://art/Tiny Swords (Update 010)/Resources/Gold Mine/GoldMine_Destroyed.png",
		"item_required" : {
			"item_nane" : "wood",
			"item_amount" : 4
		}
	},
	State.ACTIVE: {
		"texture": "res://art/Tiny Swords (Update 010)/Resources/Gold Mine/GoldMine_Inactive.png",
		"item_required" : {
			"item_nane" : "wood",
			"item_amount" : 6
		}
	},
	State.PRODUCTION: {
		"texture": "res://art/Tiny Swords (Update 010)/Resources/Gold Mine/GoldMine_Active.png",
	}
}

func change_state(new_state):
	current_state = new_state
	sprite.texture = load(mine_data[current_state]["texture"])
	match current_state:
		State.ACTIVE:
			gold_total_count = 0
		State.PRODUCTION:
			gold_capacity = randi_range(4, 8)
			produce_gold()
			

func _ready():
	change_state(State.INACTIVE)

func _on_area_2d_body_entered(body):
	if body is Player:
		character = body


func _on_area_2d_body_exited(body):
	if body is Player:
		character = null
		
func _process(delta):
	if Input.is_action_just_pressed("interact") and character != null and current_state != State.PRODUCTION:
		print("jugador interactuando con la mina de oro")
		var inventory = character.find_child("Inventory")
		if inventory:
			var item_data: Dictionary = mine_data[current_state]["item_required"]
			var item_amount_in_inventory = inventory.get_item_amount(item_data.item_nane)
			if item_amount_in_inventory >= item_data.item_amount:
				inventory.remove_item(item_data.item_nane, item_data.item_amount)
				print(inventory.get_all_items())
				change_state(current_state + 1)
			else:
				print("No te alcanza lo que tenes en el inventario. Tenes ", item_amount_in_inventory, " de ", item_data.item_amount, " necesitados")
			


func _on_timer_timeout():
	spawner.spawn_item()
	gold_total_count += 1
	print("Oro generado: ", gold_total_count)
	if gold_total_count >= gold_capacity:
		change_state(State.ACTIVE)
	else:
		produce_gold()
		
func produce_gold():
	var gold_generation_interval = randf_range(5.0, 10.0)
	spawn_timer.start(gold_generation_interval)	
