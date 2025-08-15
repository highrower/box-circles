class_name Sword extends Weapon

@export var damage: float = 1

func _ready() -> void:
	super._ready()
	weapon_name = "Sword"
	power_name = "Damage"

func scale_power() -> void:
	super.scale_power()
	damage += 1

func get_scaled_power() -> float:
	return damage
