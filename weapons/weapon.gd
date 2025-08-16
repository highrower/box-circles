class_name Weapon extends Node2D

signal hit_fighter(fighter: Node, damage: float)
signal stat_changed()

@export var weapon_name: String
@export var power_name: String
@export var base_rotation_speed: float = 5.0
@export var damage: float = 1.0

var current_rotation_speed: float

@onready var hitbox: Area2D = $Hitbox
@onready var collision_shape: CollisionShape2D = $Hitbox/CollisionShape2D
@onready var sprite: Sprite2D = $Hitbox/Sprite2D


func _ready() -> void:
	current_rotation_speed = base_rotation_speed
	hitbox.body_entered.connect(_on_hitbox_body_entered)
	hitbox.area_entered.connect(_on_hitbox_area_entered)
	setup_weapon()
	if randf() > .5:
		current_rotation_speed *= -1
	rotation = randf() * TAU


func _physics_process(delta: float) -> void:
	rotate(current_rotation_speed * delta)


func setup_weapon() -> void:
	pass
	
	
func get_display_value() -> String:
	return power_name + ": " + str(int(get_scaled_power()))


func get_scaled_power() -> float:
	return 0


func scale_power() -> void:
	stat_changed.emit()
	
	
func reverse_rotation() -> void:
	current_rotation_speed *= -1


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapons"):
		$ParrySound.play()
		reverse_rotation()


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("fighters") and not body.is_ancestor_of(self):
		if damage > 0:
			BleedManager.emit_bleed_particle(body, hitbox.global_position)
			hit_fighter.emit(body, damage)
		
