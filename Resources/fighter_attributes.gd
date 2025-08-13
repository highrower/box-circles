extends Resource
class_name FighterAttributes

@export var weapon_scene: PackedScene = preload("res://weapons/sword.tscn")
@export var base_speed = 1000.0
@export var initial_velocity := Vector2(0, 0)
@export var rotation_speed = 5.0
@export var color = Color(1, 0, 0)
@export var max_health = 20
