extends StaticBody2D

var damage 
@onready var collision: CollisionShape2D = $Collision

func _ready() -> void:
	await get_tree().create_timer(0.2).timeout
	collision.queue_free()

func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()
