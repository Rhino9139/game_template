extends PlayerState2D

@export var buffer: Timer

var locked: bool = false
var available_jumps: int = 1
var slide_buffered: bool = false
var speed_mult: float = 1.0


func process_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if available_jumps > 0:
			available_jumps -= 1
			base.perform_jump()
	elif event.is_action_pressed("slide"):
		slide_buffered = true
		buffer.start()


func enter(args: Array = [1.0]) -> void:
	print(name)
	available_jumps = 1
	slide_buffered = false
	speed_mult = args[0]
	base.perform_jump()
	rig.change_grounded(false)
	locked = true
	await get_tree().create_timer(0.1).timeout
	locked = false


func physics_update(delta: float) -> void:
	speed_mult = move_toward(speed_mult, 1.0, 1.0 * delta)
	base.handle_gravity(delta)
	base.get_move_input(delta, speed_mult)
	base.move_and_slide()


func update(_delta: float) -> void:
	if base.is_on_floor() and !locked:
		if slide_buffered:
			change_state.call("Slide")
		else:
			change_state.call("Run")


func exit() -> void:
	rig.change_grounded(true)
	buffer.stop()


func _on_buffer_timeout() -> void:
	slide_buffered = false
