extends Node

var config_path: String
var slot_01_path: String
var slot_02_path: String
var slot_03_path: String

func _init() -> void:
	config_path = "user://config.json"
	slot_01_path = "user://slot-01.json"
	slot_02_path = "user://slot-02.json"
	slot_03_path = "user://slot-03.json"

func load_file(file_path: String):
	if not FileAccess.file_exists(file_path):
		return {}
	
	var file = FileAccess.open(file_path, FileAccess.READ)
	var json_string = file.get_as_text()
	file.close()
	
	var json = JSON.new()
	var error = json.parse(json_string)
	
	if error == OK:
		return json.data
	else:
		return {}

func update_file(path: String, data: Dictionary):
	var directory = path.get_base_dir()
	if not DirAccess.dir_exists_absolute(directory):
		DirAccess.make_dir_absolute(directory)
	
	var file = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return
	
	var json_string = JSON.stringify(data, "\t")
	
	file.store_string(json_string)
	file.close()
