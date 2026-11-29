class_name PlayerStateMachine2D
extends Node

@export var base: Player2D
@export var rig: Rig3D

var states: Dictionary[StringName, PlayerState2D]
var current_state: PlayerState2D


func _ready() -> void:
	for child in get_children():
		if child is PlayerState2D:
			states[child.name] = child
			child.base = base
			child.rig = rig
			child.change_state = state_changed
	await base.ready
	set_starting_state()


func _unhandled_input(event: InputEvent) -> void:
	current_state.process_input(event)


func _process(delta: float) -> void:
	current_state.update(delta)


func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)


func set_starting_state() -> void:
	current_state = get_child(0)
	current_state.enter()


func state_changed(new_state: String, args: Array = []) -> void:
	current_state.exit()
	current_state = states[new_state]
	current_state.enter(args)
