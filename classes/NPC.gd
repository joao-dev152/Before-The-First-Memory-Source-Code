class_name NPC
extends Node2D

@export var texture : CompressedTexture2D
@export var resource : NPC_resource
@export var dialogue : String
@export var npc_location : Enums.PossibleLocations

var default_scene := preload("res://prefabs/npc_template.tscn")
var default_instance : NPC_default

func _ready() -> void:
	match npc_location:
		Enums.PossibleLocations.FOREST:
			if Game.rescued_npcs.has(resource):
				queue_free()
				return
		Enums.PossibleLocations.VILLAGE:
			if Game.helped_npcs.has(resource):
				queue_free()
				return
	
	default_instance = default_scene.instantiate()
	add_child(default_instance)
	default_instance.texture = texture
	default_instance.location = npc_location
	default_instance.dialogue = dialogue
	default_instance.resource = resource
