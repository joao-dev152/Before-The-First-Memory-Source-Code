extends PlayerAttack

#representa a colisão
@onready var collision: CollisionShape2D = $CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#chama as funções do ready da classe PlayerAttack
	super._ready()
	#define o dano do ataque
	damage = 20
	#chama o efeito de trovão e conecta o sinal
	ThunderEfect.get_node("AnimationPlayer").play("thunder")
	ThunderEfect.get_node("AnimationPlayer").connect("animation_finished", _on_animation_player_animation_finished)
	#deleta a colisão depois de alguns frames
	await get_tree().create_timer(0.2).timeout
	collision.queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#se não estiver no mundo, se deleta da cena
	if !Game.is_in_world:
		queue_free()

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	#se deleta da cena ao final da animação de trovão
	queue_free()
