extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PointLight2D.enabled = false
	$PointLight2D.visible = false
