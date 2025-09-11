extends CharacterBody2D

class_name Player

@export_group("Movement")
@export var walk_speed = 100
@export var jump_velocity = -400
@export var run_speed_damping = 1.5
@export var run_speed = 200
var speed = 100

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if Input.is_action_pressed("fire_run"):
		speed = run_speed
	else:
		speed = walk_speed
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
		$Jump_Sound.play()
		
	if Input.is_action_just_released("jump"):
		velocity.y *= 0.5
		
	var direction = Input.get_axis("left", "right")
	
	if direction:
		velocity.x = lerp(velocity.x, speed  * direction, run_speed_damping * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, speed  * delta)
		
	position.x = clamp(position.x, 0, INF)

	$AnimatedSprite2D.trigger_animation(velocity, direction)

	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is Enemy:
		(area as Enemy)._die()
