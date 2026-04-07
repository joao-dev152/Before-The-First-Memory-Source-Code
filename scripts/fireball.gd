extends CharacterBody2D

var damage
var direction : Vector2
var speed := 100

func _physics_process(_delta: float) -> void:
	velocity = direction * speed
	move_and_slide()
