extends Control

@onready var resume_btn: ButtonTraduction = $"MarginContainer/HBoxContainer/VBoxContainer/resume-btn"
@onready var language_button: OptionButton = $"../options/MarginContainer/HBoxContainer/VBoxContainer/LanguageButton"
@onready var options: Control = $"../options"
@onready var save_menu: Control = $"../SaveMenu"
@onready var slot_01: ButtonTraduction = $"../SaveMenu/MarginContainer/HBoxContainer/VBoxContainer/01"
@onready var slot_02: ButtonTraduction = $"../SaveMenu/MarginContainer/HBoxContainer/VBoxContainer/02"
@onready var slot_03: ButtonTraduction = $"../SaveMenu/MarginContainer/HBoxContainer/VBoxContainer/03"
@onready var daily_run: CheckBoxTraduction = $"../options/MarginContainer/HBoxContainer/VBoxContainer/DailyRun"

var is_going_to_menu :bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	$"../ColorRect".visible = false
	options.visible = false
	save_menu.visible = false
	
	match Options.languages:
		Enums.Languages.PORTUGUESE:
			language_button.select(0)
		Enums.Languages.ENGLISH:
			language_button.select(1)
		Enums.Languages.SPANISH:
			language_button.select(2)
	
	if Options.daily_seed_enabled:
		daily_run.button_pressed = true
	else:
		Options.daily_seed_enabled = false

func _process(_delta: float) -> void:
	if Savesystem.load_file(Savesystem.slot_01_path) != {}:
		slot_01.portuguese_text = "Espaço Salvo - 01"
		slot_01.english_text = "Saved Slot - 01"
		slot_01.spanish_text = "Espacio Ahorrado - 01"
	if Savesystem.load_file(Savesystem.slot_02_path) != {}:
		slot_02.portuguese_text = "Espaço Salvo - 02"
		slot_02.english_text = "Saved Slot - 02"
		slot_02.spanish_text = "Espacio Ahorrado - 02"
	if Savesystem.load_file(Savesystem.slot_03_path) != {}:
		slot_03.portuguese_text = "Espaço Salvo - 03"
		slot_03.english_text = "Saved Slot - 03"
		slot_03.spanish_text = "Espacio Ahorrado - 03"

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and visible == false and options.visible == false:
		get_tree().paused = true
		visible = true
		$"../ColorRect".visible = true
		resume_btn.grab_focus()
		Game.is_in_world = false

func _on_resumebtn_pressed() -> void:
	get_tree().paused = false
	visible = false
	$"../ColorRect".visible = false
	options.visible = false
	Game.is_in_world = true

func _on_backtotitlebtn_pressed() -> void:
	visible = false
	save_menu.visible = true
	is_going_to_menu = true
	slot_01.grab_focus()

func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:
			Options.languages = Enums.Languages.PORTUGUESE
		1:
			Options.languages = Enums.Languages.ENGLISH
		2:
			Options.languages = Enums.Languages.SPANISH
	
	Options.update_config()

func _on_quitcfg_pressed() -> void:
	options.visible = false
	visible = true
	resume_btn.grab_focus()

func _on_config_pressed() -> void:
	options.visible = true
	visible = false
	language_button.grab_focus()

func _on_01_pressed() -> void:
	Game.update_file(1)
	
	if is_going_to_menu:
		get_tree().change_scene_to_file("res://Menu/tittle.tscn")
	else:
		visible = true
		save_menu.visible = false
		options.visible = false

func _on_02_pressed() -> void:
	Game.update_file(2)
	
	if is_going_to_menu:
		get_tree().change_scene_to_file("res://Menu/tittle.tscn")
	else:
		visible = true
		save_menu.visible = false
		options.visible = false

func _on_03_pressed() -> void:
	Game.update_file(3)
	
	if is_going_to_menu:
		get_tree().change_scene_to_file("res://Menu/tittle.tscn")
	else:
		visible = true
		save_menu.visible = false
		options.visible = false


func _on_daily_run_pressed() -> void:
	if !Options.daily_seed_enabled:
		Options.daily_seed_enabled = true
	else:
		Options.daily_seed_enabled = false
	Game.set_rng()
	
	Options.update_config()


func _on_cancel_pressed() -> void:
	save_menu.visible = false
	visible = true
	options.visible = false


func _on_savebtn_pressed() -> void:
	visible = false
	save_menu.visible = true
	is_going_to_menu = false
	slot_01.grab_focus()
