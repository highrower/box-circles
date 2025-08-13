extends Node2D
class_name Weapon

@export var weapon_name: String
@export var power_name: String

signal hit_enemy(enemy: Node)
signal hit_weapon(weapon: Area2D)
signal stat_changed()

func get_display_value() -> String:
	return power_name + ": " + str(get_scaled_power())

func get_scaled_power() -> float:
	return 0

func scale_power() -> void:
	emit_signal("stat_changed")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapons"):
		emit_signal("hit_weapon", area)

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("fighters"):
		emit_signal("hit_enemy", body)
