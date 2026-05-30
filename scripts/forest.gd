extends Node2D

@export var player :Player = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Game.is_in_menu = false
	Game.is_in_village = false
	Game.player = player

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
