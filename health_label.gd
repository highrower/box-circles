extends Label

@export var fighter: Node = null
@export var fighter_name: String = ""

func _ready() -> void:
	if fighter:
		if fighter.has_signal("health_changed"):
			fighter.health_changed.connect(_on_health_changed)
		else:
			push_warning("Assigned fighter has no 'health_changed' signal.")
	else:
		push_warning("No fighter assigned to HealthLabel.")
	text = "{0}'s HP: {1}".format([fighter_name, str(fighter.health)])

func _on_health_changed(_old_health, new_health):
	text = "{0}'s HP: {1}".format([fighter_name, str(new_health)])
