extends Node2D
class_name Weapon

@export var weapon_name: String
@export var power_name: String
@export var base_rotation_speed: float = 10.0

signal hit_enemy(enemy: Node)
signal stat_changed()

@onready var current_rotation_speed: float = base_rotation_speed

func _ready() -> void:
	if randf() > .5:
		current_rotation_speed *= -1
	rotation = randf() * TAU

func _physics_process(delta: float) -> void:
	rotate(current_rotation_speed * delta)

func get_display_value() -> String:
	return power_name + ": " + str(int(get_scaled_power()))

func get_scaled_power() -> float:
	return 0

func scale_power() -> void:
	emit_signal("stat_changed")
	
func reverse_rotation() -> void:
	current_rotation_speed *= -1

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapons"):
		reverse_rotation()

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("fighters"):
		emit_signal("hit_enemy", body)
