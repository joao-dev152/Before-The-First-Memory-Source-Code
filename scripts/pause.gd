extends Control

@onready var resume_btn: ButtonTraduction = $"MarginContainer/HBoxContainer/VBoxContainer/resume-btn"
@onready var language_button: OptionButton = $"../options/MarginContainer/HBoxContainer/VBoxContainer/LanguageButton"
@onready var options: Control = $"../options"
@onready var daily_run: CheckBoxTraduction = $"../options/MarginContainer/HBoxContainer/VBoxContainer/DailyRun"
@onready var back_to_village: ButtonTraduction = $"MarginContainer/HBoxContainer/VBoxContainer/back-to-village"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Game.progress == 0 or Game.is_in_village:
		back_to_village.queue_free()
	
	visible = false
	$"../ColorRect".visible = false
	options.visible = false
	
	match Options.languages:
		Enums.Languages.PORTUGUESE:
			language_button.select(0)
		Enums.Languages.ENGLISH:
			language_button.select(1)
		Enums.Languages.SPANISH:
			language_button.select(2)
	
	daily_run.button_pressed = Options.daily_seed_enabled

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and visible == false and options.visible == false:
		get_tree().paused = true
		visible = true
		$"../ColorRect".visible = true
		resume_btn.grab_focus()
		Game.is_in_menu = true

func _on_resumebtn_pressed() -> void:
	get_tree().paused = false
	visible = false
	$"../ColorRect".visible = false
	options.visible = false
	Game.is_in_menu = false

func _on_backtotitlebtn_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/tittle.tscn")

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

func _on_daily_run_pressed() -> void:
	if !Options.daily_seed_enabled:
		Options.daily_seed_enabled = true
	else:
		Options.daily_seed_enabled = false
	Game.set_rng()
	
	Options.update_config()

func _on_backtovillage_pressed() -> void:
	get_tree().change_scene_to_file("res://village/village.tscn")
