extends CharacterBody2D

signal health_changed(old_value, new_value)

@export var base_speed = 250.0
var current_speed = base_speed
var sword_pivot
@export var rotation_speed = 2.0
var health = 100
var damage_taken = 10

func _ready():
	current_speed = base_speed
	velocity = Vector2(-200, -200).normalized() * current_speed
	sword_pivot = $SwordPivot
	
func _physics_process(delta):
	current_speed = lerp(current_speed, base_speed, delta)
	velocity = velocity.normalized() * current_speed
	
	var collision = move_and_collide(velocity * delta)
	if collision:
		if collision.get_collider().is_in_group("fighters"):
			current_speed += 200
		velocity = velocity.bounce(collision.get_normal())


	sword_pivot.rotate(rotation_speed * delta)

func _on_sword_area_entered(area: Area2D) -> void:
	rotation_speed *= -1


func _on_sword_body_entered(body: Node2D) -> void:
	health_changed.emit(health, health - damage_taken)
	health -= damage_taken
