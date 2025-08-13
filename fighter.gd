extends CharacterBody2D

signal health_changed(old_value: int, new_value: int)

@export var attributes: FighterAttributes 
var current_speed
var weapon
var health
var circle_draw

func _ready():
	weapon = attributes.weapon_scene.instantiate()
	weapon.hit_enemy.connect(_on_weapon_hit_enemy)
	weapon.hit_weapon.connect(_on_weapon_hit_weapon)
	add_child(weapon)
	current_speed = attributes.base_speed
	health = attributes.max_health
	velocity = attributes.initial_velocity.normalized() * current_speed
	circle_draw = $CircleDraw
	circle_draw.fill_color = attributes.color
	
func _physics_process(delta):
	current_speed = lerp(current_speed, attributes.base_speed, delta)
	velocity = velocity.normalized() * current_speed
	
	var collision = move_and_collide(velocity * delta)
	if collision:
		if collision.get_collider().is_in_group("fighters"):
			current_speed += 200
		var reflect = collision.get_remainder().bounce(collision.get_normal())
		velocity = velocity.bounce(collision.get_normal())
		move_and_collide(reflect)

	weapon.rotate(attributes.rotation_speed * delta)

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

func _on_weapon_hit_weapon() -> void:
	attributes.rotation_speed *= -1
