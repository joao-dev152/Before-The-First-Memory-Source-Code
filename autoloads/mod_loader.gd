extends Node

func _init() -> void:
	if !OS.has_feature("debug") or !FileAccess.file_exists(Savesystem.mod_list_path):
		return
	
	var mod_list = Savesystem.load_file_without_pass(Savesystem.mod_list_path)
	
	if mod_list == {}:
		return
	
	for mod in mod_list["mods"]:
		var path = mod["path"] as String
		if !FileAccess.file_exists(path):
			continue
		
		var success = ProjectSettings.load_resource_pack(path)
		if !success:
			push_error("falha ao carregar o mod:" + path)
