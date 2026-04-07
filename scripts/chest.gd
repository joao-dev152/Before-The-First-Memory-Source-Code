extends Area2D

#variável para verificar se o player está dentro da área ou não
var player_is_in := false

#verifica se a a tecla de interação foi pressionada e o player está dentro da área e toca a animação de abrir
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and player_is_in:
		$AnimationPlayer.play("open")

#quando o player entrar na área mostra o prompt e o player está dentro
func _on_body_entered(_body: Node2D) -> void:
	$AnimationPlayer.play("show-prompt")
	player_is_in = true

#quando o player sair da área esconde o prompt e o player está fora
func _on_body_exited(_body: Node2D) -> void:
	$AnimationPlayer.play("hide_prompt")
	player_is_in = false

#pega o loot e desativa a colisão e esconde o prompt
func _get_loot():
	$collision.disabled = true
	$AnimationPlayer.play("hide_prompt")
	Game.collected_amulets.append(LootManager.get_loot())
