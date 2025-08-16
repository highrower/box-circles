class_name Bow extends Weapon

@export var time_between_attacks: float = 1.0
@export var attack_time: float = 1.0
@export var ammunition: PackedScene = preload("res://Weapons/arrow.tscn")

var attack_timer: float = 0.0
var is_attacking: bool = false
var arrows_spawned: int = 0
var time_per_arrow: float = 0.0
var spawn_quantity = 1

func _ready() -> void:
	super._ready()
	weapon_name = "Bow"
	power_name = "Arrows"
	damage = 0

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	handle_attack_timing(delta)
	
func scale_power() -> void:
	super.scale_power()
	spawn_quantity += 1


func get_scaled_power() -> float:
	return spawn_quantity


func handle_attack_timing(delta: float) -> void:
	attack_timer += delta
	
	if not is_attacking:
		if attack_timer >= time_between_attacks:
			start_attack()
	else:
		var time_elapsed = attack_timer - time_between_attacks
		if spawn_quantity == 1:
			if arrows_spawned == 0:
				spawn_arrow()
				arrows_spawned = 1
		else:
			var arrows_to_spawn = int(time_elapsed / time_per_arrow) + 1
			while arrows_spawned < arrows_to_spawn and arrows_spawned < spawn_quantity:
				spawn_arrow()
				arrows_spawned += 1
		if arrows_spawned >= spawn_quantity:
			end_attack()

func start_attack() -> void:
	is_attacking = true
	arrows_spawned = 0
	if spawn_quantity > 1:
		time_per_arrow = attack_time / spawn_quantity
	else:
		time_per_arrow = 0.0


func end_attack() -> void:
	is_attacking = false
	attack_timer = 0.0


func spawn_arrow() -> void:
	var arrow: Arrow = ammunition.instantiate() 
	get_tree().current_scene.add_child(arrow)
	arrow.hit_fighter.connect(_on_arrow_hit_fighter)
	
	var fighter: Fighter = get_parent()
	var ball_radius = fighter.get_node("BallShape").shape.radius
	var bow_offset = Vector2(0, -ball_radius).rotated(global_rotation)
	var bow_position = fighter.global_position + bow_offset
	var bow_tip_offset = Vector2(0, -32)
	arrow.global_position = bow_position + bow_tip_offset.rotated(global_rotation)
	
	arrow.global_rotation = global_rotation
	var direction = Vector2.UP.rotated(global_rotation)
	arrow.setup_direction(direction)
	
func _on_arrow_hit_fighter(enemy: Node) -> void:
	scale_power()
