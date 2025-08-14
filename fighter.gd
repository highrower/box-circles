class_name Fighter extends CharacterBody2D

signal health_changed(old_value: float, new_value: float)

@export var attributes: FighterAttributes 

var weapon: Weapon
var current_speed: float
var health: float

@onready var circle_draw: Node2D = $CircleDraw

func _ready() -> void:
	weapon = attributes.weapon_scene.instantiate()
	current_speed = attributes.base_speed
	health = attributes.max_health
	weapon.hit_enemy.connect(_on_weapon_hit_enemy)
	add_child(weapon)
	velocity = Vector2.from_angle(randf() * TAU) * current_speed
	circle_draw.fill_color = attributes.color
	
func _physics_process(delta: float) -> void:
	current_speed = lerp(current_speed, attributes.base_speed, delta)
	velocity = velocity.normalized() * current_speed
	
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	if collision:
		handle_collision(collision)

func handle_collision(collision: KinematicCollision2D) -> void:
	var collider: Object = collision.get_collider()
	if collider.is_in_group("fighters"):
		current_speed += 200
	velocity = velocity.bounce(collision.get_normal())
	var reflect: Vector2 = collision.get_remainder().bounce(collision.get_normal())
	move_and_collide(reflect)


func freeze(time_scale := 0.05, duration := 1.0) -> void:
	Engine.time_scale = time_scale
	await get_tree().create_timer(duration * time_scale).timeout
	Engine.time_scale = 1.0

func die() -> void:
	queue_free()

func take_damage(amount: float) -> void:
	var old_health: float = health
	health -= amount
	health_changed.emit(old_health, health)

	if health <= 0:
		die()

func _on_weapon_hit_enemy(enemy: Node) -> void:
	if enemy != self:
		enemy.take_damage(weapon.get_scaled_power())
		weapon.scale_power()
		freeze()
