extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false
	_entered_in_village()
	Game.can_attack = false
	Game.is_in_menu = false
	Game.is_in_village = true
	Game.is_in_forest = false
	Game.input_enable = true
	Game.player_life = 100
	Game.entered_in_village.connect(_entered_in_village)

func _on_exit_body_entered(_body: Node2D) -> void:
	Game.input_enable = false
	await get_tree().create_timer(0.01).timeout
	get_tree().change_scene_to_packed(RoomManager.get_next_room())

func _on_exit_forest_body_entered(_body: Node2D) -> void:
	Game.input_enable = false
	await get_tree().create_timer(0.01).timeout
	get_tree().change_scene_to_file("res://ROOMs/forest.tscn")

func _entered_in_village():
	#muda a posição global do player
		if Game.is_in_forest:
			Game.player.global_position = Vector2(32.0, 176.0)
		else:
			return
