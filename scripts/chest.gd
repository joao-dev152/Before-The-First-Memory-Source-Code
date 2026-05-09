extends Area2D

#variável para verificar se o player está dentro da área ou não
var player_is_in := false
@onready var prompt: Sprite2D = $prompt
@onready var prompt_joystick: Sprite2D = $"prompt-joystick"

func _ready() -> void:
	if !Options.using_controler:
		prompt_joystick.hide()
		prompt.show()
	else:
		prompt.hide()
		prompt_joystick.show()

func _process(_delta: float) -> void:
	if !Options.using_controler:
		prompt_joystick.hide()
		prompt.show()
	else:
		prompt.hide()
		prompt_joystick.show()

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
	var loot = LootManager.get_loot()
	if loot:
		Game.collected_amulets.append(loot)
