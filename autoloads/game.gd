extends Node

var player: Player
var player_life = 100
var is_in_world = false
var is_in_menu = false
var progress = 0
var input_enable := true
var room_to_boss = 0
var cleaned_rooms = 0
var defeated_bosses := {}
var recent_rooms = []
var recent_limit = 5
var all_amulets := [
	preload("res://amulets/ActionAmulets/explosion_amulet.tres"),
	preload("res://amulets/SkillAmulets/dash_amulet.tres"),
	preload("res://amulets/SinergyAmulets/static_charge_amulet.tres"),
	preload("res://amulets/ActionAmulets/ancestral_thunder.tres")
]
var collected_amulets := [
	preload("res://amulets/ActionAmulets/explosion_amulet.tres")
]

var rng = RandomNumberGenerator.new()

func _ready() -> void:
	randomize()
	room_to_boss = randi_range(4, 6)
	
	set_rng()

func set_rng():
	if not Options.daily_seed_enabled:
		rng.seed = Time.get_ticks_msec()
	else:
		rng.seed = get_daily_seed()

func _process(_delta: float) -> void:
	if player_life > 100:
		player_life = 100
	
	if not is_in_world:
		for node in get_tree().get_nodes_in_group("Attacks"):
			node.queue_free()
	

func _update_life():
	player_life += 10

func _on_timer_timeout() -> void:
	_update_life()

func player_die():
	get_tree().change_scene_to_file("res://Menu/tittle.tscn")

func get_daily_seed() -> int:
	var date = Time.get_date_dict_from_system()
	
	var seed_string = str(date.year) + str(date.month).pad_zeros(2) + str(date.day).pad_zeros(2)
	return seed_string.to_int()

func update_file(slot:int):
	var collected_paths := []
	for amulet in collected_amulets:
		if amulet is Amulets:
			collected_paths.append(amulet.resource_path)
	
	var new_file = {
		"progress": progress,
		"collected_amulets": collected_paths,
		"action_path": MouseSwordControl.action_amulet.resource_path if MouseSwordControl.action_amulet != null else "",
		"skill_path": MouseSwordControl.skill_amulet.resource_path if MouseSwordControl.skill_amulet != null else "",
		"synergy_path": MouseSwordControl.synergy_amulet.resource_path if MouseSwordControl.synergy_amulet != null else ""
	}
	
	match slot:
		1:
			Savesystem.update_file(Savesystem.slot_01_path, new_file)
		2:
			Savesystem.update_file(Savesystem.slot_02_path, new_file)
		3:
			Savesystem.update_file(Savesystem.slot_03_path, new_file)

func load_save_file(file_path: String):
	if Savesystem.load_file(file_path) == {}:
		return
	
	var file = Savesystem.load_file(file_path)
	
	progress = file.get("progress", 0)
	for amulet in file.get("collected_amulets"):
		if load(amulet) is Amulets:
			collected_amulets.append(load(amulet))
	MouseSwordControl.action_amulet = load(file.get("action_path", "res://amulets/ActionAmulets/explosion_amulet.tres")) if file.get("action_path") != "" else preload("res://amulets/ActionAmulets/explosion_amulet.tres")
	MouseSwordControl.skill_amulet = load(file.get("skill_path")) if file.get("skill_path") != "" else null
	MouseSwordControl.synergy_amulet = load(file.get("synergy_path")) if file.get("synergy_path") != "" else null
	get_tree().change_scene_to_file("res://ROOMs/room_save_load.tscn")
	
	cleaned_rooms = 0
	
	match progress:
		0, 1, 2, 3:
			#early game
			room_to_boss = randi_range(4, 7)
		4, 5, 6, 7:
			#mid game
			room_to_boss = randi_range(5, 8)
		8, 9, 10:
			#late game
			room_to_boss = randi_range(6, 9)
		11, 12, 13, 14, 15:
			#pós game
			room_to_boss = randi_range(7, 15)
