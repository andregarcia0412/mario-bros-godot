extends Area2D

class_name Enemy

var h_speed: float = 20.0
var v_speed: float = 100.0
@onready var ray_cast_2d: RayCast2D = $RayCast2D

func _process(delta: float) -> void:
	position.x -= h_speed * delta
	
	if not  ray_cast_2d.is_colliding():
		position.y += v_speed * delta
