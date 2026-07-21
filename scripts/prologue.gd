extends Node2D


func _on_room_end_body_entered(_body: Node2D) -> void:
	Game.input_enable = false
	Game.can_attack = false
	
	Dialogic.start("hallway_end")

func _on_audio_stream_player_finished() -> void:
	$AudioStreamPlayer.play()
