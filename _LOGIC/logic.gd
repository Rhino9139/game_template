class_name Logic
extends Node

static var M: Logic


static func CLOSE_GAME() -> void:
	M.get_tree().quit()


static func OPEN_GAME() -> void:
	pass


static func SINGLEPLAYER_PRESSED() -> void:
	pass


func _init() -> void:
	M = self
