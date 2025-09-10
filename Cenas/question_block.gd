extends StaticBody2D

var moving:= false
var move_distance := 10
var move_speed := 100

var original_position: Vector2
var target_position: Vector2

func _ready() -> void:
	original_position = position
	target_position = original_position - Vector2(0,move_distance)


func _process(delta: float) -> void:
	if moving:
		$AnimatedSprite2D.play("empty")
		position = position.move_toward(target_position, move_speed * delta)
		
		if position.distance_to(target_position) < 0.01:
			if target_position.y < original_position.y:
				target_position = original_position
			else:
				moving = false
	

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	moving = true
	
