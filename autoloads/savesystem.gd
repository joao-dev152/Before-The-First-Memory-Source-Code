extends Node

const SECURITY_KEY := "BFTM-SAVE-0123247531927542353425"

var mod_list_path: String
var config_path: String
var slot_01_path: String
var slot_02_path: String
var slot_03_path: String
var mod_dir : String

func _init() -> void:
	mod_list_path = "user://mods/mod-list.json"
	mod_dir = "user://mods"
	config_path = "user://config.json"
	slot_01_path = "user://slot-01.dat"
	slot_02_path = "user://slot-02.dat"
	slot_03_path = "user://slot-03.dat"

func load_file(file_path: String):
	if not FileAccess.file_exists(file_path):
		return {}
	
	var file = FileAccess.open_encrypted_with_pass(file_path, FileAccess.READ, SECURITY_KEY)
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
	
	var file = FileAccess.open_encrypted_with_pass(path, FileAccess.WRITE, SECURITY_KEY)
	if file == null:
		return
	
	var json_string = JSON.stringify(data, "\t")
	
	file.store_string(json_string)
	file.close()

func load_file_without_pass(file_path: String):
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

func update_file_without_pass(path: String, data: Dictionary):
	var directory = path.get_base_dir()
	if not DirAccess.dir_exists_absolute(directory):
		DirAccess.make_dir_absolute(directory)
	
	var file = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return
	
	var json_string = JSON.stringify(data, "\t")
	
	file.store_string(json_string)
	file.close()
