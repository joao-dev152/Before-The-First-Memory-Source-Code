extends CharacterBody2D

var _is_dead := false
var _can_attack := false
var _target : CharacterBody2D
var _fireball := preload("res://prefabs/fireball.tscn")
@export var life := 60
@export var dmg := 15

@onready var _animation_tree: AnimationTree = $AnimationTree
@onready var fireball_spawnpoint: Marker2D = $"fireball-spawnpoint"
@onready var dmg_anim: AnimationPlayer = $"dmg-anim"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var sprite: Sprite2D = $sprite

var is_freezed := false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_animation_tree["parameters/conditions/can_attack"] = _can_attack
	_animation_tree["parameters/conditions/is_dead"] = _is_dead
	
	if life <= 0:
		is_freezed = false
		modulate = Color.WHITE
		_is_dead = true
	
	if is_freezed:
		animation_player.active = false
		animation_tree.active = false
		return
	
	animation_player.active = true
	animation_tree.active = true
	

func _on_findplayerarea_body_entered(body: Node2D) -> void:
	if body.name == "player" and !is_freezed:
		_can_attack = true
		_target = body

func _on_findplayerarea_body_exited(body: Node2D) -> void:
	if body.name == "player" and !is_freezed:
		_can_attack = false
		_target = null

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
	
	get_tree().current_scene.add_child(_fireball_instance)

func _on_hurtbox_area_entered(area: Area2D) -> void:
	life -= area.damage
	dmg_anim.play("dmg")
	$"dmg sfx".play()
	
	if MouseSwordControl.synergy_amulet == preload("res://amulets/SinergyAmulets/lost_ice.tres") and !is_freezed:
		freeze_effect(8.0)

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
