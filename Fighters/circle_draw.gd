extends Node2D

@export var radius: float = 64.0
@export var fill_color: Color = Color(1, 0, 0) # Red by default


func _draw() -> void:
	draw_circle(Vector2.ZERO, radius, Color.BLACK)
	draw_circle(Vector2.ZERO, radius - 4, fill_color)
