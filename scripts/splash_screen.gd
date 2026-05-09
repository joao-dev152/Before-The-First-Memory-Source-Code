extends Control


func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://Menu/tittle.tscn")
