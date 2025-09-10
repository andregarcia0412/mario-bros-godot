extends Area2D

class_name Enemy

var h_speed: float = 20.0
var v_speed: float = 100.0
var direction := -1
var collided = false
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var ray_cast_2d_2: RayCast2D = $RayCast2D2


func _process(delta: float) -> void:
	position.x += direction * h_speed * delta
	
	
	if not ray_cast_2d.is_colliding():
		position.y += v_speed * delta
	
	if ray_cast_2d_2.is_colliding():
		if not collided:
			direction *= -1
			ray_cast_2d_2.rotation *= -1 
			collided = true
			$AnimatedSprite2D.flip_h = !(direction < 0)
	else:
		collided = false
