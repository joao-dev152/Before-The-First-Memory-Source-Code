@tool
extends Area2D

enum Platetypes{
	PLATE_WOOD,
	PLATE_STONE1,
	PLATE_STONE2,
	PLATE_STONE3
}

@onready var sprite_2d: Sprite2D = $Sprite2D

@export var plate_type:Platetypes

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match plate_type:
		Platetypes.PLATE_WOOD:
			sprite_2d.region_rect = Rect2(16, 112, 16, 32)
		Platetypes.PLATE_STONE1:
			sprite_2d.region_rect = Rect2(32, 112, 16, 32)
		Platetypes.PLATE_STONE2:
			sprite_2d.region_rect = Rect2(48, 112, 16, 32)
		Platetypes.PLATE_STONE3:
			sprite_2d.region_rect = Rect2(64, 112, 16, 32)


func _on_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_body_exited(body: Node2D) -> void:
	pass # Replace with function body.
