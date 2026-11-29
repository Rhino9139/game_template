class_name PlayerState2D
extends Node

var base: Player2D
var rig: Rig3D
var change_state: Callable


func _init() -> void:
	process_mode = PROCESS_MODE_DISABLED


func enter(_args: Array = []) -> void:
	pass


func exit() -> void:
	pass


func process_input(_event: InputEvent) -> void:
	pass


func update(_delta: float) -> void:
	pass


func physics_update(_delta: float) -> void:
	pass
