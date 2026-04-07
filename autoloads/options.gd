extends Node

var languages : Enums.Languages = Enums.Languages.PORTUGUESE
var daily_seed_enabled := false
var using_controler := false

func _ready() -> void:
	if PlatformManager.platform == Enums.Platforms.CONSOLE:
		using_controler = true

	var data = Savesystem.load_file(Savesystem.config_path)
	
	languages = data.get("languages", Enums.Languages.PORTUGUESE)
	daily_seed_enabled = data.get("daily_seed_enabled", false)

func update_config():
	var new_setting = {
		"languages": languages,
		"daily_seed_enabled": daily_seed_enabled
	}
	
	Savesystem.update_file(Savesystem.config_path, new_setting)
