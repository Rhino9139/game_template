extends PlayerState2D

var locked: bool = false
var available_jumps: int = 1


func process_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if available_jumps > 0:
			available_jumps -= 1
			base.perform_jump()


func enter(_args: Array = []) -> void:
	print(name)
	available_jumps = 1
	base.perform_jump()
	rig.change_grounded(false)
	locked = true
	await get_tree().create_timer(0.1).timeout
	locked = false


func physics_update(delta: float) -> void:
	base.handle_gravity(delta)
	base.get_move_input(delta)
	base.move_and_slide()


func update(_delta: float) -> void:
	if base.is_on_floor() and !locked:
		change_state.call("Run")


func exit() -> void:
	rig.change_grounded(true)
