extends Control

var item_mod := preload("res://prefabs/item_mod.tscn")

@onready var v_box_container: VBoxContainer = $ScrollContainer/VBoxContainer
@onready var save_and_reload: ButtonTraduction = $MarginContainer/HBoxContainer/save_and_reload

# Variável local para manter os dados dos mods na memória do menu
var mod_list_local : Dictionary = {"mods": []}

var list_changed := false

@onready var save_and_reload_button: ButtonTraduction = $MarginContainer/HBoxContainer/save_and_reload

func _ready() -> void:
	save_and_reload_button.grab_focus()
	
	# Carrega e exibe os mods assim que o menu abre
	atualizar_menu_visual()

func _process(_delta: float) -> void:
	save_and_reload.disabled = !list_changed

func atualizar_menu_visual() -> void:
	# 1. Limpa os itens antigos da interface para não duplicar nós
	for child in v_box_container.get_children():
		child.queue_free()
	
	# 2. Carrega a lista atualizada do arquivo de salvamento
	mod_list_local = Savesystem.load_file_without_pass(Savesystem.mod_list_path)
	
	# Garante que a estrutura básica exista
	if mod_list_local == {} or not mod_list_local.has("mods"):
		mod_list_local = {"mods": []}
	
	var mods = mod_list_local["mods"]
	
	# 3. Instancia cada mod dentro do VBoxContainer
	for i in range(mods.size()):
		var instance = item_mod.instantiate() as ItemMod
		v_box_container.add_child(instance)
		
		# Configura o nome, status e ativa/desativa os botões de up/down
		instance.configure_item(i, mods[i], mods.size())
		
		# Conecta os sinais que o item emite de volta para este script Pai
		instance.changed_order.connect(_on_item_changed_order)
		instance.status_changed.connect(_on_item_status_changed)

func _on_item_status_changed(idx: int, new_status: bool) -> void:
	# Atualiza o estado da lista
	list_changed = true
	
	# Atualiza o status (true/false) no dicionário da memória
	mod_list_local["mods"][idx]["status"] = new_status

func _on_item_changed_order(item: ItemMod, direction: int) -> void:
	# Atualiza o estado da lista
	list_changed = true
	
	var old_idx = item.mod_idx
	var new_idx = old_idx + direction
	
	# Garante que a movimentação respeita os limites da lista (nem menor que zero, nem maior que o total)
	if new_idx < 0 or new_idx >= mod_list_local["mods"].size():
		return
	
	# 1. Move visualmente o nó dentro do VBoxContainer
	v_box_container.move_child(item, new_idx)
	
	# 2. Move o mod correspondente dentro do Array na memória
	var mod_moved = mod_list_local["mods"].pop_at(old_idx)
	mod_list_local["mods"].insert(new_idx, mod_moved)
	
	# 3. Atualiza os índices internos e os botões de todos os itens na tela
	# Isso evita ter que recarregar a tela inteira (o que causaria um 'piscado' visual)
	var total_itens = v_box_container.get_child_count()
	for i in range(total_itens):
		var child = v_box_container.get_child(i) as ItemMod
		if child:
			child.mod_idx = i
			child.up_list.disabled = (i == 0)
			child.down_list.disabled = (i == total_itens - 1)

func _on_save_and_reload_pressed() -> void:
	Savesystem.update_file_without_pass(Savesystem.mod_list_path, mod_list_local)
	
	OS.set_restart_on_exit(true)
	get_tree().quit()

func _on_cancel_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/tittle.tscn")
