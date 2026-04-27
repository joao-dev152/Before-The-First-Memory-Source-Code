extends Node2D

@export var player: Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false
	Game.can_attack = false
	Game.is_in_menu = false
	Game.is_in_village = true
	Game.player = player
	Game.input_enable = true
	Game.player_life = 100

func _on_exit_body_entered(_body: Node2D) -> void:
	Game.input_enable = false
	await get_tree().create_timer(0.01).timeout
	get_tree().change_scene_to_packed(RoomManager.get_next_room())
