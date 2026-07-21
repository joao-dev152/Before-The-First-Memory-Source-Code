class_name  Player
extends CharacterBody2D

#representa a state machine
var _state_machine

#variáveis relacionadas ao movimento do jogador
@export var _move_speed: float = 128.0
@export var _friction: float = 0.2
@export var _acceleration:float = 0.2

#representa o animation_tree
@export var _animation_tree: AnimationTree = null

#representa o efeito sonoro de dano
@onready var dmg_sfx: AudioStreamPlayer2D = $"dmg-sfx"

#armazena o escudo do amuleto Memory Shield
var _shield := preload("res://prefabs/shield.tscn")

func _ready() -> void:
	#define o player global como self]
	Game.player = self
	#define a state machine como o playback do animation_tree
	_state_machine = _animation_tree["parameters/playback"]

func _process(_delta: float) -> void:
	#garante que o movimento só ocorrerá se a entrada estiver ativada
	set_physics_process(Game.input_enable)
	#verifica a vida
	_verify_player_life()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	#animações
	_animate()
	#movimento
	_move()
	#permitir que se mova corretamente
	move_and_slide()

func _move():
	#define a direção
	var _direction: Vector2 = Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	)
	
	#verifica a direção e coloca a blend position das animações como a direção 
	if _direction != Vector2.ZERO:
		_animation_tree["parameters/idle/blend_position"] = _direction
		_animation_tree["parameters/walk/blend_position"] = _direction
		#permite o movimento com a aceleração
		velocity.x = lerp(velocity.x, _direction.normalized().x * _move_speed, _acceleration)
		velocity.y = lerp(velocity.y, _direction.normalized().y * _move_speed, _acceleration)
		return
	
	#permite que o jogador pare com fricção
	velocity.x = lerp(velocity.x, _direction.normalized().x * _move_speed, _friction)
	velocity.y = lerp(velocity.y, _direction.normalized().y * _move_speed, _friction)

func _verify_player_life():
	#verifica se a vida do player é menor ou igual a 0
	if Game.player_life <= 0:
		#se verdadeiro, chama a função de morte
		_die()

func _animate():
	#se o player estiver em movimento, chama a animação de andar
	if velocity.length() > 5:
		_state_machine.travel("walk")
		return
	#senão, chama a animação de ocioso
	_state_machine.travel("idle")

#chama o dano
func _on_hurtbox_body_entered(body: Node2D) -> void:
	#diminui a vida pelo dano do corpo
	Game.player_life -= body.damage
	#chama a animação de dano e toca o efeito sonoro
	$"dmg-anim".play("dmg")
	dmg_sfx.play()
	#se o corpo for um projétil, remove ele da cena
	if body.is_in_group("projectiles"):
		body.queue_free()

#funcções para ativar e desativar as colisões da hurtbox
func disable_collision():
	$hurtbox/collision.disabled = true

func enable_collision():
	$hurtbox/collision.disabled = false

func _die():
	#impede que o jogador ande ou ataque
	Game.is_in_menu = true
	Game.can_attack = false
	Game.input_enable = false
	#desativa a colisão do dano
	$hurtbox/collision.disabled = true
	#chama a animação de die
	_animation_tree.active = false
	$AnimationPlayer.active = false
	$"dmg-anim".play("die")
	#espera 1,5 segundos e chama a função de morte do player e deleta o jogador da cena
	await get_tree().create_timer(1.5).timeout
	Game.player_die()
	queue_free()


#skill_functions

#prepara tudo para o uso da habilidade
func use_skills():
	#faz a verificação da carga estática
	if MouseSwordControl.synergy_amulet and MouseSwordControl.synergy_amulet.id == "static_charge" and !MemoryShield.is_spawned:
		MouseSwordControl.static_charge_ready = true

#dash
func dash():
	#posição do alvo
	var target_pos := get_canvas_transform().affine_inverse() * MouseSwordControl.mouse_pos
	
	#cria o tween que fará o dash
	var tween := create_tween()
	
	#trava o movimento e o dano
	Game.input_enable = false
	$hurtbox/collision.disabled = true
	#faz o movimento e a animação
	tween.tween_property(self, "scale", Vector2(1.0, 0.5), 0.05)
	tween.parallel().tween_property(self, "global_position", target_pos, 0.1)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.05)
	#quando a animação terminar retoma o movimento e o dano
	await tween.finished
	Game.input_enable = true
	$hurtbox/collision.disabled = false

#shield
func shield():
	#instância o escudo
	var shield_instance = _shield.instantiate()
	
	#adiciona o escudo a cena
	add_child(shield_instance)
