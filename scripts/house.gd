extends StaticBody2D

@export var is_player_house := true

func _on_door_area_body_entered(_body: Node2D) -> void:
	$AnimationPlayer.play("open")

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	Game.input_enable = false
	await get_tree().create_timer(0.01).timeout
	get_tree().change_scene_to_file("res://village/house_default.tscn")
