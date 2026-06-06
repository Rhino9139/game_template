class_name MenuSystem
extends System

static var CURRENT_MENU: Control


static func CHANGE_MENU(path: String) -> void:
	CLEAR_MENU()
	CURRENT_MENU = load(path).instantiate()
	MASTER_GUI.add_child(CURRENT_MENU)


static func CLEAR_MENU() -> void:
	if CURRENT_MENU:
		CURRENT_MENU.queue_free()
