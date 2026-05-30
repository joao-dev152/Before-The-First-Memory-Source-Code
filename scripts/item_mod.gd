class_name ItemMod
extends HBoxContainer

# Sinal para avisar o Menu Pai que este item quer mudar de posição
signal changed_order(item: ItemMod, direcao: int)
signal status_changed(idx: int, novo_status: bool)

var mod_idx :int = 0

var is_mod_active := false

@onready var mod_name: Label = $ModName
@onready var status_check: CheckBox = $StatusCheck
@onready var up_list: Button = $"VBoxContainer/up-list"
@onready var down_list: Button = $"VBoxContainer/down-list"

func configure_item(idx: int, mod_data: Dictionary, mods_total: int) -> void:
	mod_idx = idx
	mod_name.text = mod_data["name"]
	status_check.button_pressed = mod_data["status"]
	is_mod_active = mod_data["status"]
	
	# Controla quais botões ficam desativados com base na posição atual
	up_list.disabled = (mod_idx == 0) # Se for o primeiro, não pode subir mais
	down_list.disabled = (mod_idx == mods_total - 1) # Se for o último, não pode descer

func _process(_delta: float) -> void:
	if mod_idx == 0:
		up_list.disabled = true
	else:
		up_list.disabled = false

func _on_uplist_pressed() -> void:
	# Envia um sinal para o nó pai: "Quero subir uma posição (-1)"
	changed_order.emit(self, -1)

func _on_downlist_pressed() -> void:
	# Envia um sinal para o nó pai: "Quero descer uma posição (+1)"
	changed_order.emit(self, 1)

func _on_status_check_toggled(toggled_on: bool) -> void:
	is_mod_active = toggled_on
	# Avisa o sistema que o status desse mod mudou
	status_changed.emit(mod_idx, toggled_on)
