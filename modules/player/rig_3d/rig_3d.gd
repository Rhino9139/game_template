class_name Rig3D
extends Node3D

@export var animator: AnimationTree
@export var armature: Node3D

var grounded: bool = true
var sliding: bool = false
var run_blend: float = 0.0


func update_direction(direction: float) -> void:
	if direction > 0.0:
		armature.rotation_degrees.y = 0.0
	elif direction < 0.0:
		armature.rotation_degrees.y = 180.0


func update_run(value: float, delta: float) -> void:
	run_blend = lerpf(run_blend, value, 20.0 * delta)
	animator.set("parameters/Run/blend_position", run_blend)


func change_grounded(new_state: bool) -> void:
	grounded = new_state
	if !grounded:
		sliding = false


func change_sliding(is_sliding: bool) -> void:
	sliding = is_sliding


func request_jump() -> void:
	animator.set("parameters/Air/Jump/request", 1)
