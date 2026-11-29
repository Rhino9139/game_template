class_name Player2D
extends CharacterBody2D

@export var rig: Rig3D

var base_speed: float = 300.0
var jump_height: float = 450.0


func _process(_delta: float) -> void:
	rig.update_direction(sign(velocity.x))


func handle_gravity(delta: float, ratio: float = 1.0) -> void:
	if !is_on_floor():
		velocity += get_gravity() * ratio * delta


func get_move_input(delta: float) -> void:
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	if input_dir.x:
		velocity.x = input_dir.x * base_speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, base_speed * 6.0 * delta)


func perform_jump() -> void:
	velocity.y = -jump_height
	rig.request_jump()


func handle_slide(current_boost: float, direction: float) -> void:
	velocity.x = base_speed * direction * current_boost
