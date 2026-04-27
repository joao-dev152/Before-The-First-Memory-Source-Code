extends Control

@onready var slot_01: ButtonTraduction = $"LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel01/slot-01"
@onready var label_1: Label = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel01/Label1
@onready var label_traduction: LabelTraduction = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel01/LabelTraduction
@onready var slot_02: ButtonTraduction = $"LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel02/slot-02"
@onready var label_2: Label = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel02/Label2
@onready var label_traduction_2: LabelTraduction = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel02/LabelTraduction2
@onready var slot_03: ButtonTraduction = $"LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel03/slot-03"
@onready var label_3: Label = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel03/Label3
@onready var label_traduction_3: LabelTraduction = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel03/LabelTraduction3
@onready var continue_btn: ButtonTraduction = $VBoxContainer/HBoxContainer/ButtonTraduction
@onready var load_menu: Control = $LoadMenu
@onready var gameover_menu: VBoxContainer = $VBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Game.can_attack = false
	Game.player = null
	Game.is_in_menu = true
	Game.is_in_village = false
	_set_saves_porcent()
	continue_btn.grab_focus()
	
	if Savesystem.load_file(Savesystem.slot_01_path) != {} or Savesystem.load_file(Savesystem.slot_02_path) != {} or Savesystem.load_file(Savesystem.slot_03_path) != {}:
		continue_btn.disabled = false
	
	if Savesystem.load_file(Savesystem.slot_01_path) != {}:
		slot_01.disabled = false
	else:
		slot_01.disabled = true
	
	if Savesystem.load_file(Savesystem.slot_02_path) != {}:
		slot_02.disabled = false
	else:
		slot_02.disabled = true
	
	if Savesystem.load_file(Savesystem.slot_03_path) != {}:
		slot_03.disabled = false
	else:
		slot_03.disabled = true

func _on_button_traduction_pressed() -> void:
	load_menu.show()
	gameover_menu.hide()
	slot_01.grab_focus()

func _on_button_traduction_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/tittle.tscn")

func _set_saves_porcent():
	@warning_ignore("shadowed_variable")
	var slot_01 = Savesystem.load_file(Savesystem.slot_01_path)
	@warning_ignore("shadowed_variable")
	var slot_02 = Savesystem.load_file(Savesystem.slot_02_path)
	@warning_ignore("shadowed_variable")
	var slot_03 = Savesystem.load_file(Savesystem.slot_03_path)
	
	if slot_01 != {}:
		label_1.show()
		label_traduction.hide()
		label_1.text = str("%02d%%" % Game.calculate_progress(1))
	else:
		label_traduction.show()
		label_1.hide()
	
	if slot_02 != {}:
		label_2.show()
		label_traduction_2.hide()
		label_2.text = str("%02d%%" % Game.calculate_progress(2))
	else:
		label_2.hide()
		label_traduction_2.show()
	
	if slot_03 != {}:
		label_3.show()
		label_traduction_3.hide()
		label_3.text = str("%02d%%" % Game.calculate_progress(3))
	else:
		label_3.hide()
		label_traduction_3.show()


func _on_slot_01_pressed() -> void:
	Game.load_save_file(Savesystem.slot_01_path)

func _on_slot_02_pressed() -> void:
	Game.load_save_file(Savesystem.slot_02_path)

func _on_slot_03_pressed() -> void:
	Game.load_save_file(Savesystem.slot_03_path)

func _on_cancel_pressed() -> void:
	load_menu.hide()
	gameover_menu.show()
	continue_btn.grab_focus()
