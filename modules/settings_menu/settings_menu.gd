class_name SettingsMenu
extends Control


@export var subscribers: Array[Control]


func _on_back_pressed() -> void:
	pass


func _on_default_pressed() -> void:
	ConfigManager.set_defaults()
	get_tree().call_group("Setting", "update")
