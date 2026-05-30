extends Node2D


func _on_room_end_body_entered(_body: Node2D) -> void:
	var dialog := "hallway_end"
	match Options.languages:
		Enums.Languages.PORTUGUESE:
			dialog = "hallway_end-ptbr"
		Enums.Languages.ENGLISH:
			dialog = "hallway_end-en"
		Enums.Languages.SPANISH:
			dialog = "hallway_end-es"
	
	Game.input_enable = false
	Game.can_attack = false
	
	Dialogic.start(dialog)

func _on_audio_stream_player_finished() -> void:
	$AudioStreamPlayer.play()
