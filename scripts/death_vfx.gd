extends Node2D

var slashes = []
var is_drawing = false
#função que começa os cortes
func start_slashes():
	#apaga todos os cortes existentes
	slashes.clear()
	#gera um corte aleatório e adiciona aos cortes
	for i in range(randi_range(10, 15)):
		var start = Vector2(randf_range(-200, 200), randf_range(-200, 200))
		var end = start + Vector2(randf_range(-150, 150), randf_range(-150, 150))
		slashes.append({"start": start, "end": end})
	#faz a geração dos cortes e trava para não duplicar
	is_drawing = true
	queue_redraw()
	await get_tree().create_timer(0.2).timeout
	is_drawing = false
	queue_redraw()

#gera os cortes
func _draw() -> void:
	#se estiver desenhando, gera o corte visual
	if is_drawing:
		for s in slashes:
			draw_line(s.start, s.end, Color.WHITE, 3.0)
			draw_line(s.start, s.end, Color.CYAN, 1.0)
