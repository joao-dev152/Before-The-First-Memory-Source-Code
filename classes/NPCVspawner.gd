class_name NPCVillageSpawner
extends Node2D

@export var instance_prefab: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.1).timeout
	var spawned_instance := instance_prefab.instantiate()
	if !Game.rescued_npcs.has(spawned_instance.resource) or Game.helped_npcs.has(spawned_instance.resource):
		spawned_instance.queue_free()
		queue_free()
		return
	
	add_sibling(spawned_instance)
	spawned_instance.global_position = global_position
	queue_free()
