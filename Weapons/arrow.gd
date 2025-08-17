class_name Arrow extends Area2D

signal hit_fighter(fighter: Node)

@export var move_speed: float = 1000.0
@export var velocity: Vector2 = Vector2.ZERO
@export var impact_stream: AudioStream


func _ready() -> void:
	body_entered.connect(_on_hitbox_body_entered)
	area_entered.connect(_on_hitbox_area_entered)


func _physics_process(delta: float) -> void:
	position += velocity * delta 


func setup_direction(direction: Vector2) -> void:
	velocity = direction * move_speed


func destroy_self() -> void:
	queue_free()
	
func _impact_sfx() -> void:
	if impact_stream:
		AudioManager.play(impact_stream)

func _on_hitbox_area_entered(area: Area2D) -> void:
	if not area.is_in_group("arrows"):
		destroy_self()


func _on_hitbox_body_entered(body: Node2D) -> void:
	if not body.is_ancestor_of(self): 
		if body.is_in_group("fighters"):
			hit_fighter.emit(body)
			BleedManager.emit_bleed_particle(body, global_position)
			_impact_sfx()
		destroy_self()
