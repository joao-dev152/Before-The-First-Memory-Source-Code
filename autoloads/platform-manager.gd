extends Node

#general
var platform :Enums.Platforms

func _ready() -> void:
	match OS.get_name():
		"Windows", "Linux", "MacOS":
			if OS.has_feature("steam_deck"):
				platform = Enums.Platforms.CONSOLE
				return
			platform = Enums.Platforms.PC
		_:
			platform = Enums.Platforms.CONSOLE

func _process(_delta: float) -> void:
	pass
