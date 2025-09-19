class_name Attack extends Area2D

@export var attack_damage := 50
@export var divide_damage_among_enemies := true

var damageables_in_range := []

func deal_damage_to_enemies():
	var damage_amount : float
	if damageables_in_range.size() > 0:
		if divide_damage_among_enemies:
			damage_amount = attack_damage / damageables_in_range.size()
		for damageable in damageables_in_range:
			if is_instance_valid(damageable):
				damageable.receive_damage(damage_amount)
			else:
				damageables_in_range.erase(damageable)
		
	
func on_damageable_died(emitter_node):
	damageables_in_range.erase(emitter_node)


func _on_body_entered(body):
	var damageable = body.find_child("HealthComponent")
	if damageable:
		damageables_in_range.append(damageable)
		damageable.death.connect(on_damageable_died.bind(damageable))


func _on_body_exited(body):
	var damageable = body.find_child("HealthComponent")
	if damageable:
		damageables_in_range.erase(damageable)
