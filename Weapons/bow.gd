class_name Bow extends Weapon

@export var time_between_attacks: float = 1.0
@export var attack_time: float = .5
@export var ammunition: PackedScene = preload("res://Weapons/arrow.tscn")

var attack_cooldown := 0.0
var arrow_cooldown := 0.0
var arrows_left := 0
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
	attack_cooldown -= delta
	if arrows_left > 0:
		arrow_cooldown -= delta
		if arrow_cooldown <= 0.0:
			spawn_arrow()
			arrows_left -= 1
			if arrows_left > 0:
				arrow_cooldown = attack_time / spawn_quantity
	else:
		if attack_cooldown <= 0.0:
			start_attack()

func start_attack() -> void:
	arrows_left = spawn_quantity
	arrow_cooldown = 0.0   # fire immediately
	attack_cooldown = time_between_attacks

func spawn_arrow() -> void:
	var arrow: Arrow = ammunition.instantiate() 
	arrow.hit_fighter.connect(_on_arrow_hit_fighter)
	
	var fighter: Fighter = get_parent()
	var ball_radius = fighter.get_node("BallShape").shape.radius
	var bow_offset = Vector2(0, -ball_radius).rotated(global_rotation)
	var bow_position = fighter.global_position + bow_offset
	var bow_tip_offset = Vector2(0, -32)
	
	arrow.global_position = bow_position + bow_tip_offset.rotated(global_rotation)
	arrow.global_rotation = global_rotation
	arrow.setup_direction(Vector2.UP.rotated(global_rotation))
	arrow.monitoring = false
	
	get_tree().current_scene.add_child(arrow)
	arrow.call_deferred("set", "monitoring", true)
	
func _on_arrow_hit_fighter(enemy: Node) -> void:
	scale_power()
