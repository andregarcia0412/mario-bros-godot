extends Area2D

class_name Enemy

var h_speed: float = 20.0
var v_speed: float = 100.0
var direction := -1
var collided = false
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var ray_cast_2d_2: RayCast2D = $RayCast2D2
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _process(delta: float) -> void:
	position.x += direction * h_speed * delta
	
	
	if not ray_cast_2d.is_colliding():
		position.y += v_speed * delta
	
	if ray_cast_2d_2.is_colliding():
		if not collided:
			direction *= -1
			ray_cast_2d_2.rotation *= -1 
			collided = true
			animated_sprite_2d.flip_h = !(direction < 0)
	else:
		collided = false

func _die():
	h_speed = 0
	v_speed = 0
	animated_sprite_2d.play("dead")
	
func _die_from_hit():
	h_speed = 0
	v_speed = 0
	rotation_degrees = 180
	
	set_collision_layer_value(3, false)
	set_collision_mask_value(1, false)
	
	var die_tween = get_tree().create_tween()
	die_tween.tween_property(self, "position", position + Vector2(0, -10), .08)
	die_tween.chain().tween_property(self, "position", position + Vector2(0, 400), 4)
