extends AnimatedSprite2D

var jump := false

func trigger_animation(velocity: Vector2, direction: int):
	if direction != 0 and not jump:
		scale.x = direction
		
	if get_parent().is_on_floor():
		jump = false
		
	if not get_parent().is_on_floor():
		play("small_jump")
		jump = true
		
	elif sign(velocity.x) != sign(direction) and velocity.x != 0 and direction != 0:
		play("small_slide")
	elif velocity.x != 0:
		play("small_run")
	else:
		play("small_idle")
