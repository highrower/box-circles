class_name Fighter extends CharacterBody2D

signal health_changed(old_value: float, new_value: float)

@export var weapon_scene: PackedScene = preload("res://Weapons/sword.tscn")
@export var base_speed := 1000.0

@export var max_health := 20.0

var current_speed: float
var health: float
var weapon: Weapon

@onready var circle_draw: Node2D = $CircleDraw

func _ready() -> void:
	setup_weapon()
	current_speed = base_speed
	health = max_health
	velocity = Vector2.from_angle(randf() * TAU) * current_speed
	
func _physics_process(delta: float) -> void:
	current_speed = lerp(current_speed, base_speed, delta)
	velocity = velocity.normalized() * current_speed
	
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	if collision:
		handle_collision(collision)
		
func setup_weapon() -> void:
	weapon = weapon_scene.instantiate()
	weapon.hit_fighter.connect(_on_weapon_hit_fighter)
	weapon.get_node("Hitbox").position.y -= $BallShape.shape.radius
	add_child(weapon)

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
	visible = false
	set_physics_process(false)
	set_process(false)
	set_collision_layer_value(2, false)
	set_collision_mask_value(2, false)
	set_collision_mask_value(1, false)
	await $DamagedSound.finished
	queue_free()

func take_damage(amount: float) -> void:
	var old_health: float = health
	health -= amount
	health_changed.emit(old_health, health)
	$DamagedSound.play()

	if health <= 0:
		die()
		
func set_color(color: Color) -> void:
	circle_draw.fill_color = color
	
func get_color() -> Color:
	return circle_draw.fill_color

func _on_weapon_hit_fighter(fighter: Node) -> void:
	if fighter != self:
		fighter.take_damage(weapon.get_scaled_power())
		weapon.scale_power()
		freeze()
