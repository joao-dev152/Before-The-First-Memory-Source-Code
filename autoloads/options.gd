extends Node

var languages : Enums.Languages = Enums.Languages.PORTUGUESE
var daily_seed_enabled := false
var using_controler := false

var no_controller_error := false

func _ready() -> void:
	if PlatformManager.platform == Enums.Platforms.CONSOLE:
		using_controler = true
	
	Input.joy_connection_changed.connect(_on_joy_conenection_changed)
	_check_initial_controlers()

	var data = Savesystem.load_file_without_pass(Savesystem.config_path)
	
	languages = data.get("languages", Enums.Languages.PORTUGUESE)
	daily_seed_enabled = data.get("daily_seed_enabled", false)

func update_config():
	var new_setting = {
		"languages": languages,
		"daily_seed_enabled": daily_seed_enabled
	}
	
	Savesystem.update_file_without_pass(Savesystem.config_path, new_setting)

@warning_ignore("unused_parameter")
func _on_joy_conenection_changed(device_id: int, connected: bool):
	if connected:
		using_controler = true
		ControlFeedback.control_show_connect()
		if no_controller_error:
			no_controller_error = false
			get_tree().paused = false
			ConsoleNoControl.hide()
	else:
		using_controler = false
		ControlFeedback.control_show_disconnect()
		if PlatformManager.platform == Enums.Platforms.CONSOLE:
			get_tree().paused = true
			ConsoleNoControl.show()
			no_controller_error = true

func _check_initial_controlers():
	var controllers = Input.get_connected_joypads()
	if controllers.size() > 0:
		using_controler = true
		ControlFeedback.control_show_connect()
