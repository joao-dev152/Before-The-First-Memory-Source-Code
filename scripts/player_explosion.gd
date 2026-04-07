extends PlayerAttack

#representa a colisão
@onready var collision: CollisionShape2D = $Collision

func _ready() -> void:
	#chama as funções do ready da classe PlayerAttack
	super._ready()
	#define o dano do ataque e deleta a colisão depois de alguns frames
	damage = 5
	await get_tree().create_timer(0.2).timeout
	collision.queue_free()

func _process(_delta: float) -> void:
	#se não estiver no mundo, se deleta da cena
	if !Game.is_in_world:
		queue_free()

func _on_animated_sprite_2d_animation_finished() -> void:
	#se deleta da cena ao final da animação
	queue_free()
