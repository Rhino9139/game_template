extends PlayerState2D


func enter(_args: Array = []) -> void:
	print(name)


func process_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		change_state.call("Jump", [1.0])
	elif event.is_action_pressed("slide"):
		change_state.call("Slide")


func physics_update(delta: float) -> void:
	base.handle_gravity(delta)
	base.get_move_input(delta)
	base.move_and_slide()
	var ratio: float = absf(base.velocity.x / base.base_speed)
	rig.update_run(ratio, delta)
