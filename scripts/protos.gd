extends CharacterBody2D

var _is_dead := false
var _can_attack := false
var _target : CharacterBody2D
var _fireball := preload("res://prefabs/fireball.tscn")
var _yellow_shooter_ball := preload("res://actors/yellow_shooter_ball.tscn")
var need_to_run = true
var is_freezed := false

@export var trackvision2d :TrackVision2D
@export var life := 480
@export var dmg := 25
@export var target : CharacterBody2D
@export var speed := 50

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var _animation_tree: AnimationTree = $AnimationTree
@onready var fireball_spawnpoint: Marker2D = $"fireball-spawnpoint"
@onready var dmg_anim: AnimationPlayer = $"dmg-anim"
@onready var naviagent: NavigationAgent2D = $naviagent
@onready var fp_collision: CollisionShape2D = $"find-player-area/collision"
@onready var spawn_timer: Timer = $spawn_timer
@onready var sprite: Sprite2D = $sprite
@onready var death_vfx: Node2D = $DeathVFX

func _ready() -> void:
	start_boss_intro()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if life <= 0:
		is_freezed = false
		modulate = Color.WHITE
		boss_death_sequence()
	
	if _is_dead:
		_die()
	_animation_tree["parameters/conditions/can_attack"] = _can_attack
	_animation_tree["parameters/conditions/is_dead"] = _is_dead
	
	if is_freezed:
		animation_player.active = false
		_animation_tree.active = false
		return
	
	animation_player.active = true
	_animation_tree.active = true
	
	
	
	if need_to_run:
		
		var direction = to_local(naviagent.get_next_path_position()).normalized()
		velocity = direction * speed
		
		
		move_and_slide()
	

func _on_findplayerarea_body_entered(body: Node2D) -> void:
	if body.name == "player" and !is_freezed:
		_can_attack = true
		_target = body

func _on_findplayerarea_body_exited(body: Node2D) -> void:
	if body.name == "player" and !is_freezed:
		_can_attack = false

func _attack():
	if is_freezed:
		return
	
	await get_tree().create_timer(randf_range(0.2, 0.4)).timeout
	if _target == null:
		return
	
	$"fireball-sfx".play()
	
	var _fireball_instance = _fireball.instantiate()
	
	_fireball_instance.global_position = fireball_spawnpoint.global_position
	_fireball_instance.damage = dmg
	_fireball_instance.direction = global_position.direction_to(_target.global_position)
	_fireball_instance.scale = Vector2(4.0, 4.0)
	_fireball_instance.speed = 200
	
	get_tree().current_scene.add_child(_fireball_instance)

func _on_hurtbox_area_entered(area: Area2D) -> void:
	life -= area.damage
	dmg_anim.play("dmg")
	$"dmg sfx".play()

func _on_navitimer_timeout() -> void:
	go_to_target()

func go_to_target():
	naviagent.target_position = target.global_position

func _on_spawn_timer_timeout() -> void:
	if !is_freezed:
		return
	
	var yellow_shooter_ball_instance = _yellow_shooter_ball.instantiate()
	
	yellow_shooter_ball_instance.global_position = fireball_spawnpoint.global_position
	yellow_shooter_ball_instance.target = target
	
	add_sibling(yellow_shooter_ball_instance)

func _die():
	is_freezed = false
	randomize()
	need_to_run = false
	Game.cleaned_rooms = 0
	Game.room_to_boss = randi_range(4,7)
	Game.progress += 1
	Game.defeated_bosses["Protos"] = get_tree().current_scene.boss_id
	var loot = LootManager.get_loot()
	if loot:
		Game.collected_amulets.append(loot)
	set_process(false)

func start_boss_intro():
	is_freezed = false
	Game.input_enable = false
	need_to_run = false
	fp_collision.disabled = true
	trackvision2d.movement_camera(1.5, global_position * 1.25, false)
	trackvision2d.zoom_anim(0.5, Vector2(8.0, 8.0), Vector2(8.0, 8.0))
	await get_tree().create_timer(0.6).timeout
	BossUI.appear_with_name("Protos")
	await get_tree().create_timer(1.5).timeout
	trackvision2d.movement_camera(0.5, target.global_position, false)
	trackvision2d.zoom_anim(0.5, Vector2(5, 5), Vector2(8, 8))
	await get_tree().create_timer(1.0).timeout
	Game.input_enable = true
	target.set_physics_process(true)
	target.set_process(true)
	trackvision2d.follow_player = true
	need_to_run = true
	spawn_timer.start()
	fp_collision.disabled = false

func boss_death_sequence():
	is_freezed = false
	var canvas_modulate = CanvasModulate.new()
	canvas_modulate.color = Color.BLACK
	add_child(canvas_modulate)
	$PointLight2D.show()
	need_to_run = false
	Game.input_enable = false
	Engine.time_scale = 0.15
	for node in get_tree().get_nodes_in_group("Attacks"):
		node.queue_free()
	for node in get_tree().get_nodes_in_group("Enemies"):
		if node != self:
			node.queue_free()
	for node in get_tree().get_nodes_in_group("projectiles"):
		node.queue_free()
	Game.player.hide()
	spawn_timer.stop()
	_can_attack = false
	fp_collision.disabled = true
	
	trackvision2d.movement_camera(0.1, global_position , false)
	trackvision2d.zoom_anim(0.1, Vector2(12.0, 12.0), Vector2(5.0, 5.0))
	
	sprite.modulate = Color.BLACK
	death_vfx.start_slashes()
	await get_tree().create_timer(0.1).timeout
	
	ThunderEfect.get_node("AnimationPlayer").play("thunder")
	sprite.modulate = Color.WHITE
	Engine.time_scale = 1.0
	trackvision2d.zoom_anim(0.3, Vector2(5.0, 5.0), Vector2(12.0, 12.0))
	_is_dead = true
	
	await get_tree().create_timer(4.0).timeout
	Game.player.show()
	Game.input_enable = true
	trackvision2d.follow_player = true
	target.set_physics_process(true)
	target.set_process(true)
	canvas_modulate.queue_free()
	$PointLight2D.hide()

func _on_hurtbox_body_entered(body: Node2D) -> void:
	life -= body.damage
	dmg_anim.play("dmg")
	$"dmg sfx".play()
	if MouseSwordControl.synergy_amulet == preload("res://amulets/SinergyAmulets/lost_ice.tres") and !is_freezed:
		freeze_effect(2.0)

func freeze_effect(duration: float):
	_can_attack = false
	is_freezed = true
	var original_color = Color.WHITE
	sprite.modulate = Color(0.3, 0.7, 1.0, 1.0) # Tom azulado/gelo
	
	# Timer para descongelar
	await get_tree().create_timer(duration).timeout
	
	# Volta ao normal
	is_freezed = false
	sprite.modulate = original_color
