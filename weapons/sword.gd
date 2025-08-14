extends Weapon
class_name Sword

@export var damage: float = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	weapon_name = "Sword"
	power_name = "Damage"

func scale_power() -> void:
	damage += 1
	emit_signal("stat_changed")

func get_scaled_power() -> float:
	return damage
