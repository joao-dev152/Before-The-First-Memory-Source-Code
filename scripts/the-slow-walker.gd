extends CharacterBody2D

@export var speed := 50
@export var target :CharacterBody2D
@export var life := 30
@export var damage := 10
@onready var naviagent: NavigationAgent2D = $naviagent
@onready var collision: CollisionShape2D = $CollisionShape2D

var explosion = preload("res://prefabs/explosion.tscn")
var need_to_run = true

func _process(_delta: float) -> void:
	if need_to_run:
		
		var direction = to_local(naviagent.get_next_path_position()).normalized()
		velocity = direction * speed
		
		
		move_and_slide()
	
	if life <= 0:
		$AnimationPlayer.play("die")
		need_to_run = false
		set_process(false)

func go_to_target():
	naviagent.target_position = target.global_position

func _on_navitimer_timeout() -> void:
	go_to_target()

func _on_playerdetect_body_entered(_body: Node2D) -> void:
	$anim.play("explode")
	$AnimationPlayer.play("expand")
	need_to_run = false

func _on_anim_animation_finished() -> void:
	var explosion_instance = explosion.instantiate()
	add_sibling(explosion_instance)
	explosion_instance.global_position = global_position
	explosion_instance.damage = damage
	queue_free()

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "expand" or anim_name == "die":
		var explosion_instance = explosion.instantiate()
		add_sibling(explosion_instance)
		explosion_instance.global_position = global_position
		explosion_instance.damage = damage
		queue_free()

func _on_hurtbox_area_entered(area: Area2D) -> void:
	life -= area.damage
	if life > 0:
		$AnimationPlayer.play("dmg")
		$"dmg sfx".play()
