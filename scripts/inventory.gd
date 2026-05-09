extends Control

@onready var slot_01: SlotButton = $collection/HBoxContainer/ActionContainer/slot01
@onready var action_slot: BuildSlotButton = $Build/VBoxContainer/HBoxContainer/ActionSlot
@onready var skill_slot: BuildSlotButton = $Build/VBoxContainer/HBoxContainer/SkillSlot
@onready var synergy_slot: BuildSlotButton = $Build/VBoxContainer/HBoxContainer2/SynergySlot
@onready var description: LabelTraduction = $"amulet-description/Description"
@onready var amulet_icon: TextureRect = $"amulet-general/amulet icon"
@onready var amulet_name: LabelTraduction = $"amulet-general/amulet name"
@onready var amulet_type: LabelTraduction = $"amulet-general/VBoxContainer/amulet type"
@onready var action_amulet_type: LabelTraduction = $"amulet-general/VBoxContainer/action amulet type"

var is_working := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func _process(_delta: float) -> void:
	set_amulet_info()
	if is_working:
		Game.can_attack = false
		Game.is_in_menu = true

#faz o ajuste da descrição do amuleto atual
func set_amulet_info():
	var current_btn := get_viewport().gui_get_focus_owner()
	
	if !current_btn:
		return
	
	if current_btn is SlotButton:
		var amulet = current_btn.amulet
		
		if !amulet:
			return
		
		if !Game.collected_amulets.has(amulet):
			return
		
		#prepara a descrição
		description.portuguese_text = amulet.description_pt_br
		description.english_text = amulet.description_en
		description.spanish_text = amulet.description_es
		
		#prepara o nome do amuleto e o ícone
		amulet_icon.texture = amulet.icon
		amulet_name.portuguese_text = amulet.amulet_name_pt_br
		amulet_name.english_text = amulet.amulet_name_en
		amulet_name.spanish_text = amulet.amulet_name_es
		
		#prepara o tipo do amuleto
		if amulet is ActionAmulet:
			set_amulet_type_action(amulet)
		elif amulet is SkillAmulet:
			set_amulet_type_skill()
		elif amulet is SynergyAmulet:
			set_amulet_type_synergy()

#função para definir o tipo do amuleto para ação
func set_amulet_type_action(amulet):
	#define o texto do tipo de amuleto
	amulet_type.portuguese_text = "Amuleto de Ação"
	amulet_type.english_text = "Action Amulet"
	amulet_type.spanish_text = "Amuleto de Acción"
	#define o tipo do amuleto de ação
	if amulet.action_type == Enums.ActionType.CLICK_POS:
		action_amulet_type.portuguese_text = "Na posição do clique"
		action_amulet_type.english_text = "Click position"
		action_amulet_type.spanish_text = "En la posición de clic"
	else:
		action_amulet_type.portuguese_text = "Projétil"
		action_amulet_type.english_text = "Projectile"
		action_amulet_type.spanish_text = "Proyectil"

#função para definir o tipo do amuleto para habilidade
func set_amulet_type_skill():
	#remove o texto do tipo de ação
	action_amulet_type.portuguese_text = ""
	action_amulet_type.english_text = ""
	action_amulet_type.spanish_text = ""

	#define o texto do tipo de amuleto
	amulet_type.portuguese_text = "Amuleto de habilidade"
	amulet_type.english_text = "Skill amulet"
	amulet_type.spanish_text = "Amuleto de habilidad"

#função para definir o tipo de amuleto para sinergia
func set_amulet_type_synergy():
	#remove o texto do tipo de ação
	action_amulet_type.portuguese_text = ""
	action_amulet_type.english_text = ""
	action_amulet_type.spanish_text = ""
	
	#define o texto do tipo de amuleto
	amulet_type.portuguese_text = "Amuleto de sinergia"
	amulet_type.english_text = "Synergy amulet"
	amulet_type.spanish_text = "Amuleto de sinergia"

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("open_inventory"):
		set_amulet_info()
		is_working = true
		visible = true
		Game.input_enable = false
		Game.is_in_menu = true
		Game.can_attack = false
		slot_01.grab_focus()

func _on_quitbtn_pressed() -> void:
	is_working = false
	visible = false
	Game.input_enable = true
	Game.is_in_menu = false
	if !Game.is_in_village:
		Game.can_attack = true
	if MouseSwordControl.action_amulet == null:
		MouseSwordControl.action_amulet = preload("res://amulets/ActionAmulets/explosion_amulet.tres")

func _on_slot_pressed() -> void:
	var focus_btn = get_viewport().gui_get_focus_owner()
	
	if not focus_btn:
		return

	if focus_btn is SlotButton:
		if focus_btn.amulet == null:
			return

		match focus_btn.type:
			Enums.AmuletType.ACTION:
				MouseSwordControl.action_amulet = focus_btn.amulet
			Enums.AmuletType.SKILL:
				MouseSwordControl.skill_amulet = focus_btn.amulet
			Enums.AmuletType.SYNERGY:
				MouseSwordControl.synergy_amulet = focus_btn.amulet
		return
	
	elif focus_btn is BuildSlotButton:
		match focus_btn.type:
			Enums.AmuletType.ACTION:
				MouseSwordControl.action_amulet = null
			Enums.AmuletType.SKILL:
				MouseSwordControl.skill_amulet = null
			Enums.AmuletType.SYNERGY:
				MouseSwordControl.synergy_amulet = null
