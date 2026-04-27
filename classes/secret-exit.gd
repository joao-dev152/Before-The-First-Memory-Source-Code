class_name SecretExit
extends Area2D

@export var secret_scene : PackedScene

func _ready() -> void:
	body_entered.connect(_body_entered)

func _body_entered(body):
	if body is Player:
		Game.input_enable = false
		await get_tree().create_timer(0.1).timeout
		get_tree().change_scene_to_packed(secret_scene)
