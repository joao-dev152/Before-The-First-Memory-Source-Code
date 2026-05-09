class_name MemoryShield
extends StaticBody2D

var life := 50.0

static var instances_in_scene := 0
static var is_spawned := false

static func reset_counter():
	instances_in_scene = 0
	is_spawned = false

func _process(_delta: float) -> void:
	if life <= 0 or MouseSwordControl.skill_amulet != preload("res://amulets/SkillAmulets/memory-shield.tres"):
		is_spawned = false
		get_parent().enable_collision()
		queue_free()

func _enter_tree() -> void:
	if instances_in_scene == 3 or is_spawned:
		queue_free()
		return
	
	get_parent().disable_collision()
	
	is_spawned = true
	
	instances_in_scene += 1

func _on_area_2d_body_entered(body: Node2D) -> void:
	life -= body.damage
	body.queue_free()
