class_name SimpleSapwner extends Node2D

@export var item_to_spawnear: PackedScene
@export var min_item := 1
@export var max_item := 1
@export var min_spawn_x = -32
@export var max_spawn_x = 32
@export var min_spawn_y = -32
@export var max_spawn_y = 32

@export var spawn_parent: NodePath
var parent_node: Node

func _ready():
	if spawn_parent:
		parent_node = get_node(spawn_parent)

func spawn_item():
	if item_to_spawnear == null:
		return
	var item_amount = randi_range(min_item, max_item)
	for i in item_amount:
		var item := item_to_spawnear.instantiate()
		item.global_position = global_position + Vector2(randi_range(min_spawn_x, max_spawn_x), randi_range(min_spawn_y, max_spawn_y))
		if parent_node != null:
			parent_node.get_parent().call_deferred("add_child", item)
		else:
			get_tree().root.call_deferred("add_child", item)
