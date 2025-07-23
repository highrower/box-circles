extends Label

@export var fighter_name: String = ""

func _ready() -> void:
    var fighter = get_parent() as CharacterBody2D # or your Fighter class if registered
    if fighter and fighter.has_signal("health_changed"):
        fighter.health_changed.connect(_on_health_changed)
        text = str(fighter.health)

func _on_health_changed(_old_health, new_health):
    text = str(new_health)