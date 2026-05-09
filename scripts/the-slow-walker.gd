extends CharacterBody2D

@export var speed := 50
@export var target :CharacterBody2D
@export var life := 30
@export var damage := 10
@onready var naviagent: NavigationAgent2D = $naviagent
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: AnimatedSprite2D = $anim

var is_freezed := false
var explosion = preload("res://prefabs/explosion.tscn")
var need_to_run = true

func _process(_delta: float) -> void:
	if life <= 0:
		is_freezed = false
		modulate = Color.WHITE
		$AnimationPlayer.play("die")
		need_to_run = false
		set_process(false)
	
	if is_freezed:
		animation_player.active = false
		return
	
	if need_to_run:
		animation_player.active = true
		
		var direction = to_local(naviagent.get_next_path_position()).normalized()
		velocity = direction * speed
		
		
		move_and_slide()
	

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

func _on_hurtbox_body_entered(body: Node2D) -> void:
	life -= body.damage
	if life > 0:
		$AnimationPlayer.play("dmg")
		$"dmg sfx".play()
		if MouseSwordControl.synergy_amulet == preload("res://amulets/SinergyAmulets/lost_ice.tres") and !is_freezed:
			freeze_effect(8.0)

func freeze_effect(duration: float):
	is_freezed = true
	var original_color = Color.WHITE
	sprite.modulate = Color(0.3, 0.7, 1.0, 1.0) # Tom azulado/gelo
	
	# Timer para descongelar
	await get_tree().create_timer(duration).timeout
	
	# Volta ao normal
	is_freezed = false
	sprite.modulate = original_color
