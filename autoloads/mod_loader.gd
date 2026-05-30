extends Node

func _init() -> void:
	if!FileAccess.file_exists(Savesystem.mod_list_path):
		return
	
	var mod_list = Savesystem.load_file_without_pass(Savesystem.mod_list_path)
	
	if mod_list == {} or not mod_list.has("mods"):
		mod_list = {"mods": []}
	
	for mod in mod_list["mods"]:
		var path = mod["path"] as String
		var status = mod["status"] as bool
		if !FileAccess.file_exists(path):
			continue
		
		if !status:
			continue
		
		var success = ProjectSettings.load_resource_pack(path)
		if !success:
			push_error("falha ao carregar o mod:" + path)

func _ready() -> void:
	var mod_dir := DirAccess.open(Savesystem.mod_dir)
	var mod_list = Savesystem.load_file_without_pass(Savesystem.mod_list_path)
	
	if mod_list == {} or not mod_list["mods"]:
		mod_list = {"mods": []}
	
	#variável para impedir que o arquivo seja salvo se a lista não mudar
	var list_changed = false
	
	if mod_dir:
		mod_dir.list_dir_begin()
		var file_name = mod_dir.get_next()
		
		while file_name != "":
			if not mod_dir.current_is_dir():
				if file_name.ends_with(".pck"):
					var new_mod = {
						"name": file_name,
						"path": Savesystem.mod_dir + file_name,
						"status": false
					}
					#checa se o mod já existe na lista
					var mod_exists = false
					for mod in mod_list["mods"]:
						if mod["name"] == new_mod["name"] and mod["path"] == new_mod["path"]:
							mod_exists = true
							break
					
					if !mod_exists:
						mod_list["mods"].append(new_mod)
						list_changed = true
			file_name = mod_dir.get_next() #avança para o próximo arquivo
		mod_dir.list_dir_end()
		
		#AGORA: se a pasta terminou de ser lida e os mods foram adicionados...
		if list_changed:
			Savesystem.update_file_without_pass(Savesystem.mod_list_path, mod_list)
