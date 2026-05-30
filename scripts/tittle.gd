extends Control

@onready var start_btn: Button = $"MarginContainer/MarginContainer/HBoxContainer/VBoxContainer/start-btn"
@onready var menu: MarginContainer = $MarginContainer
@onready var options: Control = $options
@onready var language_selector: OptionButton = $"options/MarginContainer/HBoxContainer/VBoxContainer/Language-selector"
@onready var daily_run: CheckBoxTraduction = $options/MarginContainer/HBoxContainer/VBoxContainer/DailyRun
@onready var continue_btn: ButtonTraduction = $"MarginContainer/MarginContainer/HBoxContainer/VBoxContainer/continue-btn"
@onready var slot_01: ButtonTraduction = $"LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel01/slot-01"
@onready var slot_02: ButtonTraduction = $"LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel02/slot-02"
@onready var slot_03: ButtonTraduction = $"LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel03/slot-03"
@onready var load_menu: Control = $LoadMenu
@onready var version: Label = $MarginContainer/MarginContainer/VBoxContainer/version
@onready var itch_io: Button = $MarginContainer/MarginContainer/VBoxContainer/HBoxContainer/Itch_io
@onready var youtube: Button = $MarginContainer/MarginContainer/VBoxContainer/HBoxContainer/Youtube
@onready var discord: Button = $MarginContainer/MarginContainer/VBoxContainer/HBoxContainer/Discord
@onready var label_1: Label = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel01/Label1
@onready var label_traduction: LabelTraduction = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel01/LabelTraduction
@onready var label_2: Label = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel02/Label2
@onready var label_traduction_2: LabelTraduction = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel02/LabelTraduction2
@onready var label_3: Label = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel03/Label3
@onready var label_traduction_3: LabelTraduction = $LoadMenu/MarginContainer/HBoxContainer/VBoxContainer/Panel03/LabelTraduction3
@onready var light_effect: PointLight2D = $"light-effect"
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	Game.is_in_menu = true
	get_tree().paused = false
	ThunderEfect.get_node("PointLight2D").enabled = false
	Dialogic.end_timeline()
	start_btn.grab_focus()
	Game.is_in_menu = true
	Game.defeated_bosses.clear()
	Game.collected_amulets.clear()
	Game.can_attack = false
	Game.player_life = 100
	Game.input_enable = true
	options.visible = false
	load_menu.visible = false
	menu.visible = true
	_set_saves_porcent()
	version.text = ProjectSettings.get_setting("application/config/version")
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
	
	match Options.languages:
		Enums.Languages.PORTUGUESE:
			language_selector.select(0)
		Enums.Languages.ENGLISH:
			language_selector.select(1)
		Enums.Languages.SPANISH:
			language_selector.select(2)
	
	if Options.daily_seed_enabled:
		daily_run.button_pressed = true
	else:
		Options.daily_seed_enabled = false

func _on_startbtn_pressed() -> void:
	Game.can_attack = false
	animation_player.play("fade_out")

func _on_creditsbtn_pressed() -> void:
	pass # Replace with function body.

func _on_config_pressed() -> void:
	language_selector.grab_focus()
	options.visible = true
	menu.visible = false
	load_menu.visible = false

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
	start_btn.grab_focus()
	options.visible = false
	menu.visible = true
	load_menu.visible = false

func _on_daily_run_pressed() -> void:
	if !Options.daily_seed_enabled:
		Options.daily_seed_enabled = true
	else:
		Options.daily_seed_enabled = false
	Game.set_rng()
	
	Options.update_config()

func _on_continuebtn_pressed() -> void:
	slot_01.grab_focus()
	load_menu.visible = true
	menu.visible = false
	options.visible = false

func _on_01_slot_pressed() -> void:
	Game.is_in_menu = false
	Game.load_save_file(Savesystem.slot_01_path)

func _on_02_slot_pressed() -> void:
	Game.is_in_menu = false
	Game.load_save_file(Savesystem.slot_02_path)

func _on_03_slot_pressed() -> void:
	Game.is_in_menu = false
	Game.load_save_file(Savesystem.slot_03_path)

func _on_cancel_pressed() -> void:
	menu.visible = true
	options.visible = false
	load_menu.visible = false
	start_btn.grab_focus()

func _on_itch_io_pressed() -> void:
	OS.shell_open("https://jgminidev.itch.io/before-the-first-memory")

func _on_youtube_pressed() -> void:
	OS.shell_open("https://www.youtube.com/@Jgminidev")

func _on_discord_pressed() -> void:
	OS.shell_open("https://discord.gg/7JDW8d9SDF")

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

func _on_timer_timeout() -> void:
	var light_tween := create_tween()
	
	light_tween.tween_property(light_effect, "global_position", Vector2(653.0, randi_range(1229, 1046)), randf_range(0.5, 1.0))
	light_tween.tween_property(light_effect, "global_position", Vector2(653.0, 1371.0), randf_range(0.5, 1.0))

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_out":
		get_tree().change_scene_to_file("res://UX/first_cutscene.tscn")

#quando o botão para ir para o gerenciador de mods for pressionado
func _on_button_traduction_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/menu_mods.tscn")
