class_name Arrow extends Area2D

signal hit_fighter(enemy: Node)

@export var move_speed: float = 1000.0
@export var velocity: Vector2 = Vector2.ZERO


func _ready() -> void:
	body_entered.connect(_on_hitbox_body_entered)
	area_entered.connect(_on_hitbox_area_entered)


func _physics_process(delta: float) -> void:
	position += velocity * delta 


func setup_direction(direction: Vector2) -> void:
	velocity = direction * move_speed


func destroy_self() -> void:
	queue_free()


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapons"):
		$impact_sound.play()
	destroy_self()


func _on_hitbox_body_entered(body: Node2D) -> void:
	if not body.is_ancestor_of(self): 
		if body.is_in_group("fighters"):
			BleedManager.emit_bleed_particle(body, global_position)
			hit_fighter.emit(body)
		destroy_self()
