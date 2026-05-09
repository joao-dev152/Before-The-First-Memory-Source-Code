extends PlayerAttack

const MAX_INSTANCE_NUMBER := 5

@onready var collision: CollisionShape2D = $collision
@onready var animation_player: AnimationPlayer = $AnimationPlayer

static  var instance_number := 0#conta o número de instâncias do ataque

var click_pos : Vector2
var is_going := true   # Começa indo
var is_backing := false
var speed := 450.0     # Velocidade do voo
var return_threshold := 10.0 # Distância para considerar que chegou

func _enter_tree() -> void:
	if instance_number == MAX_INSTANCE_NUMBER:
		queue_free()

func _ready() -> void:
	instance_number += 1
	super._ready()
	damage = 10
	# Se o seu AnimationPlayer tiver uma animação de giro, dê play aqui
	if animation_player.has_animation("spin"):
		animation_player.play("spin")

func _process(delta: float) -> void:
	if Game.is_in_menu:
		queue_free()
		return

	if is_going:
		_handle_going(delta)
	elif is_backing:
		_handle_backing(delta)

# Lógica de Ida
func _handle_going(delta: float) -> void:
	# Move em direção ao local onde o jogador clicou
	global_position = global_position.move_toward(click_pos, speed * delta)
	
	# Se chegou muito perto do destino, começa a voltar
	if global_position.distance_to(click_pos) < return_threshold:
		is_going = false
		is_backing = true

# Lógica de Volta
func _handle_backing(delta: float) -> void:
	# Atualiza o destino em tempo real para a posição atual do player
	var player_pos = Game.player.global_position
	global_position = global_position.move_toward(player_pos, speed * delta)
	
	# Se voltou para o player, deleta o bumerangue
	if global_position.distance_to(player_pos) < return_threshold:
		queue_free()

func _exit_tree() -> void:
	instance_number -= 1
