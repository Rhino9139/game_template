class_name Game
extends Node


func _ready() -> void:
	configure_settings()
	Logic.OPEN_GAME()


func configure_settings() -> void:
	ConfigManager.check_for_config()
	ConfigManager.apply_settings()
