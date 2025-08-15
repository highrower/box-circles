extends Node

@onready var bleed_particle: PackedScene = preload("res://Enviornment/bleed_particle.tscn")

func emit_bleed_particle(fighter: Node2D, weapon_position: Vector2) -> void:
	var bleed: Node = bleed_particle.instantiate()
	var fighter_position: Vector2 = fighter.get_node("BallShape").global_position
	var collision_estimation: Vector2 = (weapon_position + fighter_position) / 2
	get_tree().current_scene.add_child(bleed)
	bleed.global_position = collision_estimation
	var hit_direction: Vector2 = (fighter_position - weapon_position).normalized()
	var gpu_particles := bleed.get_child(0) as GPUParticles2D
	var blood_color: Color = darken_color(fighter.get_color(), 0.25)
	gpu_particles.process_material = gpu_particles.process_material.duplicate()
	gpu_particles.process_material.color = blood_color
	gpu_particles.process_material.direction = Vector3(hit_direction.x, hit_direction.y, 0)
	gpu_particles.emitting = true
	
	gpu_particles.finished.connect(func() -> void: bleed.queue_free())

func darken_color(color: Color, amount: float) -> Color:
	var darkened: Color = color
	darkened.r *= (1.0 - amount)
	darkened.g *= (1.0 - amount) 
	darkened.b *= (1.0 - amount)
	return darkened
