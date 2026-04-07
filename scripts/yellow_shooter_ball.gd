extends CharacterBody2D

var _is_dead := false
var _can_attack := false
var _target : CharacterBody2D
var _fireball := preload("res://prefabs/fireball.tscn")
var need_to_run = true

@export var life := 120
@export var dmg := 15
@export var target : CharacterBody2D
@export var speed := 100

@onready var _animation_tree: AnimationTree = $AnimationTree
@onready var fireball_spawnpoint: Marker2D = $"fireball-spawnpoint"
@onready var dmg_anim: AnimationPlayer = $"dmg-anim"
@onready var naviagent: NavigationAgent2D = $naviagent

func _ready() -> void:
	@warning_ignore("narrowing_conversion")
	speed -= randf_range(10, 20)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if life <= 0:
		_is_dead = true
		need_to_run = false
		set_process(false)
	
	_animation_tree["parameters/conditions/can_attack"] = _can_attack
	_animation_tree["parameters/conditions/is_dead"] = _is_dead
	
	if need_to_run:
		
		var direction = to_local(naviagent.get_next_path_position()).normalized()
		velocity = direction * speed
		
		
		move_and_slide()
	

func _on_findplayerarea_body_entered(body: Node2D) -> void:
	if body.name == "player":
		_can_attack = true
		_target = body

func _on_findplayerarea_body_exited(body: Node2D) -> void:
	if body.name == "player":
		_can_attack = false
		_target = null

func _attack():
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


func _on_navitimer_timeout() -> void:
	go_to_target()

func go_to_target():
	naviagent.target_position = target.global_position
