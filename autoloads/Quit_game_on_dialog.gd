extends Node

func quit():
	var fade_out = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	var bus_index = AudioServer.get_bus_index("Master")
	fade_out.tween_property(GlobalCanvasModulate, "color", Color.BLACK, 3.0)
	fade_out.set_parallel().tween_method(func(value): AudioServer.set_bus_volume_db(bus_index, value), 0.0, -80.0, 3.0)
	await fade_out.finished
	get_tree().quit()
