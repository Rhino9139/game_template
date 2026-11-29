extends PlayerState2D

var slide_boost: float = 3.0
var current_boost: float
var direction: float = 1.0
var locked: bool = false


func enter(_args: Array = []) -> void:
	print(name)
	locked = true
	current_boost = slide_boost
	direction = sign(base.velocity.x)
	rig.change_sliding(true)
	print(direction)
	await get_tree().create_timer(0.1).timeout
	locked = false


func process_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		change_state.call("Jump")


func physics_update(delta: float) -> void:
	current_boost = move_toward(current_boost, 1.0, 6.0 * delta)
	base.handle_gravity(delta)
	base.handle_slide(current_boost, direction)
	base.move_and_slide()


func update(_delta: float) -> void:
	if locked:
		return
	if abs(base.velocity.x) <= base.base_speed * 1.1:
		change_state.call("Run")


func exit() -> void:
	rig.change_sliding(false)
