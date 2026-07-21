extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Game.is_in_menu = false
	Game.is_in_village = false
	Game.is_in_forest = true
	Game.input_enable = true

func _on_exit_body_entered(_body: Node2D) -> void:
	Game.input_enable = false
	await get_tree().create_timer(0.01).timeout
	Game.to_village()
