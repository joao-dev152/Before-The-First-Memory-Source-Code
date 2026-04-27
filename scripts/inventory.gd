extends Control

@onready var slot_01: SlotButton = $collection/HBoxContainer/ActionContainer/slot01
@onready var action_slot: BuildSlotButton = $Build/VBoxContainer/HBoxContainer/ActionSlot
@onready var skill_slot: BuildSlotButton = $Build/VBoxContainer/HBoxContainer/SkillSlot
@onready var synergy_slot: BuildSlotButton = $Build/VBoxContainer/HBoxContainer2/SynergySlot

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("open_inventory"):
		visible = true
		Game.input_enable = false
		Game.is_in_menu = true
		Game.can_attack = false
		slot_01.grab_focus()

func _on_quitbtn_pressed() -> void:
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
