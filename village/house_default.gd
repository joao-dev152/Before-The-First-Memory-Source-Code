extends Node2D

@export var player : Player

var npc_note := preload("res://prefabs/NPC_note.tscn")

var is_in_lamp :=false
var is_in_note := false
@onready var prompt_lamp: Sprite2D = $"save-lamp/prompt"
@onready var prompt_joystick_lamp: Sprite2D = $"save-lamp/prompt-joystick"
@onready var prompt_note: Sprite2D = $mission_note/prompt
@onready var prompt_joystick_note: Sprite2D = $"mission_note/prompt-joystick"
@onready var label_1: Label = $"save screen/Control/MarginContainer/VBoxContainer/Panel01/Label1"
@onready var label_2: Label = $"save screen/Control/MarginContainer/VBoxContainer/Panel02/Label2"
@onready var label_3: Label = $"save screen/Control/MarginContainer/VBoxContainer/Panel03/Label3"
@onready var label_traduction: LabelTraduction = $"save screen/Control/MarginContainer/VBoxContainer/Panel01/LabelTraduction"
@onready var label_traduction_2: LabelTraduction = $"save screen/Control/MarginContainer/VBoxContainer/Panel02/LabelTraduction2"
@onready var label_traduction_3: LabelTraduction = $"save screen/Control/MarginContainer/VBoxContainer/Panel03/LabelTraduction3"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false
	Game.can_attack = false
	Game.is_in_menu = false
	Game.is_in_village = true
	Game.player = player
	Game.input_enable = true
	_set_saves_porcent()
	$"save screen".hide()
	$mission_screen.hide()
	if !Options.using_controler:
		prompt_joystick_lamp.hide()
		prompt_joystick_note.hide()
		prompt_lamp.show()
		prompt_note.show()
	else:
		prompt_lamp.hide()
		prompt_note.hide()
		prompt_joystick_lamp.show()
		prompt_joystick_note.show()

func _process(_delta: float) -> void:
	if !Options.using_controler:
		prompt_joystick_lamp.hide()
		prompt_lamp.show()
	else:
		prompt_lamp.hide()
		prompt_joystick_lamp.show()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		if is_in_lamp:
			$"save screen".show()
			$"save screen/Control/MarginContainer/VBoxContainer/Panel01/slot-01".grab_focus()
			Game.input_enable = false
		elif is_in_note:
			$mission_screen.show()
			Game.input_enable = false

func _on_exit_body_entered(_body: Node2D) -> void:
	Game.input_enable = false
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://village/village.tscn")

func _on_savelamp_body_entered(_body: Node2D) -> void:
	is_in_lamp = true
	is_in_note = false
	$"save-lamp/fade-prompt".play("show-prompt")

func _on_savelamp_body_exited(_body: Node2D) -> void:
	is_in_lamp = false
	$"save-lamp/fade-prompt".play("hide-prompt")

func _on_slot_01_pressed() -> void:
	Game.update_file(1)
	$"save screen".hide()
	Game.input_enable = true
	_set_saves_porcent()

func _on_slot_02_pressed() -> void:
	Game.update_file(2)
	$"save screen".hide()
	Game.input_enable = true
	_set_saves_porcent()

func _on_slot_03_pressed() -> void:
	Game.update_file(3)
	$"save screen".hide()
	Game.input_enable = true
	_set_saves_porcent()

func _on_quitcfg_pressed() -> void:
	$"save screen".hide()
	Game.input_enable = true

#define a porcentagem do save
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

func _on_mission_note_body_entered(_body: Node2D) -> void:
	is_in_lamp = false
	is_in_note = true
	$"mission_note/fade-prompt".play("show-prompt")

func _on_mission_note_body_exited(_body: Node2D) -> void:
	is_in_note = false
	$"mission_note/fade-prompt".play("hide-prompt")

func _on_go_to_forest_pressed() -> void:
	Game.input_enable = true
	get_tree().change_scene_to_file("res://ROOMs/forest.tscn")
