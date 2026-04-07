@tool
extends Node

func _ready() -> void:
	if not ProjectSettings.has_setting("my_game/saving_system/debug_save_path"):
		ProjectSettings.set_setting("my_game/saving_system/debug_save_path", "D:/game dev/saving/Before The First Memory")
		ProjectSettings.save()
