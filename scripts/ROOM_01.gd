extends Node2D

@export var player: Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Game.is_in_menu = false
	Game.can_attack = true
	Game.is_in_village = false
	Game.cleaned_rooms = 0
	Game.defeated_bosses.clear()
	Game.input_enable = true
	Game.player = player
	Game.collected_amulets.clear()
	Game.collected_amulets = [
		preload("res://amulets/ActionAmulets/explosion_amulet.tres")
	]
	MouseSwordControl.action_amulet = preload("res://amulets/ActionAmulets/explosion_amulet.tres")
	MouseSwordControl.skill_amulet = null
	MouseSwordControl.synergy_amulet = null
	MouseSwordControl.static_charge_ready = false

func _on_playerteleporter_body_entered(_body: Node2D) -> void:
	Game.input_enable = false
	await get_tree().create_timer(0.01).timeout
	get_tree().change_scene_to_packed(RoomManager.get_next_room())
