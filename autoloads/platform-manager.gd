extends Node

#general
var platform :Enums.Platforms

func _ready() -> void:
	match OS.get_name():
		"Windows", "Linux", "MacOS":
			platform = Enums.Platforms.PC

func _process(_delta: float) -> void:
	pass
