class_name Dagger extends Weapon

@export var speed: float = 1

func _ready() -> void:
	super._ready()
	weapon_name = "Dagger"
	power_name = "Speed"

func scale_power() -> void:
	super.scale_power()
	speed += 1 
	if current_rotation_speed > 0:
		current_rotation_speed += (base_rotation_speed / 5) * speed
	else:
		current_rotation_speed -= (base_rotation_speed / 5) * speed

func get_scaled_power() -> float:
	return speed
