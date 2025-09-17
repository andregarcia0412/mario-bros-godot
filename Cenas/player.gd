extends CharacterBody2D

class_name Player

@export_group("Movement")
@export var walk_speed = 100
@export var jump_velocity = -400
@export var run_speed_damping = 1.5
@export var run_speed = 200
var speed = 100

@export_group("Stompimg Enemies")
@export var min_stomp_degree = 35
@export var max_stomp_degree = 145
@export var stomp_y_velocity = -150

@onready var area_2d: Area2D = $Area2D
var is_dead = false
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
	if not (area is Enemy) and is_dead:
		return
		
	if (area is Koopa) and (area as Koopa).in_shell:
		(area as Koopa)._on_stomp(global_position)
		return
	
	var angle = rad_to_deg(position.angle_to_point((area as Enemy).position))
	
	if angle > min_stomp_degree and angle < max_stomp_degree:
		(area as Enemy)._die()
		velocity.y = stomp_y_velocity
	else:
		_die()

func _die():
	is_dead = true
	$AnimatedSprite2D.play("small_die")
	area_2d.set_collision_layer_value(1, false)
	area_2d.set_collision_mask_value(3, false)
	area_2d.set_collision_mask_value(4, false)
	set_physics_process(false)
	
	var death_tween = get_tree().create_tween()
	death_tween.tween_property(self,"position", position + Vector2(0, -25), 0.3)
	death_tween.tween_property(self,"position", position + Vector2(0,250),2)
	death_tween.tween_callback(func (): get_tree().reload_current_scene())
