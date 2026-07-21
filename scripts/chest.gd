extends Area2D

#variáveis para identificar o tipo de item a ser encontrado no baú
enum CHEST_TYPE {AMULET_CHEST, ITEM_CHEST}
@export var chest_type := CHEST_TYPE.AMULET_CHEST

#item treasure
@export var wood := 0
@export var iron := 0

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
	
	if chest_type == CHEST_TYPE.ITEM_CHEST and Game.wood + wood >= 999:
		wood = 0
	if chest_type == CHEST_TYPE.ITEM_CHEST and Game.iron + iron >= 999:
		iron = 0
	
	if chest_type == CHEST_TYPE.ITEM_CHEST and Game.wood + wood >= 999 and Game.iron >= 999:
		queue_free()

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
	if chest_type == CHEST_TYPE.AMULET_CHEST:
		$collision.disabled = true
		$AnimationPlayer.play("hide_prompt")
		var loot = LootManager.get_loot()
		if loot:
			Game.collected_amulets.append(loot)
	elif chest_type == CHEST_TYPE.ITEM_CHEST:
		Game.wood += wood
		Game.iron += iron
