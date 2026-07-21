extends Node

signal npcs_updated
signal entered_in_village

var is_in_forest = false
var player: Player
var max_life := 100
var player_life := 100
var is_diyng := false
var can_attack := false
var is_in_menu := true
var progress = 0
var input_enable := true
var room_to_boss = 0
var cleaned_rooms = 0
var is_in_village = false
var gold := 0
var iron := 0
var wood := 0
var defeated_bosses := {}
var recent_rooms = []
var recent_limit = 5
var all_amulets := [
	preload("res://amulets/ActionAmulets/explosion_amulet.tres"),
	preload("res://amulets/SkillAmulets/dash_amulet.tres"),
	preload("res://amulets/SinergyAmulets/static_charge_amulet.tres"),
	preload("res://amulets/ActionAmulets/ancestral_thunder.tres"),
	preload("res://amulets/ActionAmulets/boomerang-gun.tres"),
	preload("res://amulets/SinergyAmulets/lost_ice.tres"),
	preload("res://amulets/SkillAmulets/memory-shield.tres")
]
var collected_amulets := [
	preload("res://amulets/ActionAmulets/explosion_amulet.tres")
]

var all_npcs := [
	preload("res://assets/NPCs/Robson.png")
]
var rescued_npcs := []
var helped_npcs := []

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
	if player_life > max_life and not is_diyng:
		player_life = 100
	

	
	if not can_attack:
		for node in get_tree().get_nodes_in_group("Attacks"):
			node.queue_free()

func _update_life():
	player_life += 10

func _on_timer_timeout() -> void:
	_update_life()

func player_die():
	for music in get_tree().current_scene.get_children():
		if music is not AudioStreamPlayer or music is not AudioStreamPlayer2D or music is not AudioStreamPlayer3D:
			music.queue_free()

	get_tree().change_scene_to_file("res://Menu/gameover.tscn")

func get_daily_seed() -> int:
	var date = Time.get_date_dict_from_system()
	
	var seed_string = str(date.year) + str(date.month).pad_zeros(2) + str(date.day).pad_zeros(2)
	return seed_string.to_int()

func update_file(slot:int):
	var collected_paths := []
	for amulet in collected_amulets:
		if amulet is Amulets and amulet != null:
			collected_paths.append(amulet.resource_path)
	var rescued_paths := []
	for npc in rescued_npcs:
		if npc is NPC_resource and npc != null:
			rescued_paths.append(npc.resource_path)
	var helped_paths := []
	for npc in helped_npcs:
		if npc is NPC_resource and npc != null:
			helped_paths.append(npc.resource_path)
	
	var new_file = {
		"progress": progress,
		"defeated_bosses": defeated_bosses,
		"collected_amulets": collected_paths,
		"rescued_npcs": rescued_paths,
		"helped_npcs": helped_paths,
		"action_path": MouseSwordControl.action_amulet.resource_path if MouseSwordControl.action_amulet != null else "",
		"skill_path": MouseSwordControl.skill_amulet.resource_path if MouseSwordControl.skill_amulet != null else "",
		"synergy_path": MouseSwordControl.synergy_amulet.resource_path if MouseSwordControl.synergy_amulet != null else "",
		"wood": wood,
		"iron": iron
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
	
	collected_amulets.clear()
	rescued_npcs.clear()
	helped_npcs.clear()
	
	progress = file.get("progress", 0)
	for amulet in file.get("collected_amulets", ["res://amulets/ActionAmulets/explosion_amulet.tres"]):
		if load(amulet) is Amulets:
			collected_amulets.append(load(amulet))
	for npc in file.get("rescued_npcs", []):
		if load(npc) is NPC_resource:
			rescued_npcs.append(load(npc))
	for npc in file.get("helped_npcs", []):
		if load(npc) is NPC_resource:
			helped_npcs.append(load(npc))
	wood = file.get("wood", 0)
	iron = file.get("iron", 0)
	defeated_bosses = file.get("defeated_bosses", [])
	MouseSwordControl.action_amulet = load(file.get("action_path", "res://amulets/ActionAmulets/explosion_amulet.tres")) if file.get("action_path") != "" else preload("res://amulets/ActionAmulets/explosion_amulet.tres")
	MouseSwordControl.skill_amulet = load(file.get("skill_path")) if file.get("skill_path") != "" else null
	MouseSwordControl.synergy_amulet = load(file.get("synergy_path")) if file.get("synergy_path") != "" else null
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
			room_to_boss = randi_range(10, 15)
	
	is_in_village = true
	get_tree().change_scene_to_file("res://village/village.tscn")

func calculate_progress(file_slot: int):
	var file
	match file_slot:
		1:
			file = Savesystem.load_file(Savesystem.slot_01_path)
		2:
			file = Savesystem.load_file(Savesystem.slot_02_path)
		3:
			file = Savesystem.load_file(Savesystem.slot_03_path)
	
	var prog_ponts = file.get("progress") * 3
	var collectable_points = file.get("collected_amulets").size()
	var npc_points := 0
	if file.has("rescued_npcs") and file.has("helped_npcs"):
		npc_points = file.get("rescued_npcs", []).size() + file.get("helped_npcs").size()
	
	return int(prog_ponts + collectable_points + npc_points)

func rescue_npc(npc_path: String):
	var npc := load(npc_path)
	rescued_npcs.append(npc)
	npcs_updated.emit()
	input_enable = true

func help_npc(npc_path: String):
	var npc := load(npc_path)
	
	helped_npcs.append(npc)
	npcs_updated.emit()
	input_enable = true

func to_village():
	get_tree().change_scene_to_file("res://village/village.tscn")
	#espera uma mudança na árvore de nós
	await get_tree().tree_changed
	
	#verifica se entrou na cena da vila
	if get_tree().root.name == "village":
		#impedir que algo seja feito enquanto a cena não for carregada
		if not get_tree().current_scene.is_node_ready():
			await get_tree().current_scene.ready
		#emite o sinal
		entered_in_village.emit()

func clear_progress():
	progress = 0
	is_in_forest = false
	is_in_village = false
	collected_amulets = [preload("res://amulets/ActionAmulets/explosion_amulet.tres")]
	rescued_npcs.clear()
	helped_npcs.clear()
	room_to_boss = 0
	gold = 0
	iron = 0
	wood = 0
	defeated_bosses.clear()
	recent_rooms.clear()

func enable_input():
	input_enable = true
