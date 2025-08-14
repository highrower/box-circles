extends Label

@export var fighter_name: String = ""

func _ready() -> void:
	var fighter: Fighter = get_parent()
	if fighter and fighter.has_signal("health_changed"):
		fighter.health_changed.connect(_on_health_changed)
		text = str(int(fighter.attributes.max_health))

func _on_health_changed(_old_health: float, new_health: float) -> void:
	text = str(int(new_health))
