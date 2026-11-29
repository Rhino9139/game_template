class_name System
extends Node

static var MASTER_GUI: CanvasLayer
static var MASTER_2D: Node2D
static var MASTER_3D: Node3D


func _ready() -> void:
	MASTER_GUI = %GUI
	MASTER_2D = %"2D"
	MASTER_3D = %"3D"
