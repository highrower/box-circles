extends CharacterBody2D

signal health_changed(old_value: int, new_value: int)

@export var base_speed = 1000.0
@export var initial_velocity := Vector2(-200, -200)
@export var rotation_speed = 5.0
@export var color = Color(1, 0, 0)

var current_speed = base_speed
var weapon
var health = 20
var circle_draw

func _ready():
	current_speed = base_speed
	velocity = initial_velocity.normalized() * current_speed
	weapon = $weapon
	circle_draw = $CircleDraw
	circle_draw.fill_color = color
	
func _physics_process(delta):
	current_speed = lerp(current_speed, base_speed, delta)
	velocity = velocity.normalized() * current_speed
	
	var collision = move_and_collide(velocity * delta)
	if collision:
		if collision.get_collider().is_in_group("fighters"):
			current_speed += 200
		var reflect = collision.get_remainder().bounce(collision.get_normal())
		velocity = velocity.bounce(collision.get_normal())
		move_and_collide(reflect)

	weapon.rotate(rotation_speed * delta)

func freeze(time_scale=0.05, duration=1.0):
	Engine.time_scale = time_scale
	await get_tree().create_timer(duration * time_scale).timeout
	Engine.time_scale = 1.0

func die():
	queue_free()

func take_damage(amount: int):
	var old_health = health
	health -= amount
	health_changed.emit(old_health, health)

	if health <= 0:
		die()

func _on_weapon_hit_enemy(enemy: Node) -> void:
	if enemy != self:
		enemy.take_damage(weapon.get_scaled_power())
		weapon.scale_power()
		freeze()

func _on_weapon_hit_weapon(weapon: Area2D) -> void:
	rotation_speed *= -1
