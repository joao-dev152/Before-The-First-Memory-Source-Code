extends Node2D

@export var room_type : Enums.RoomType
@export var min_progress : int
@export var max_progress : int
@export var must_clear : bool
@export var boss_id : String
@export var weight := 10
@export var player: Player
@export var exit:Area2D
@export var exit_barrier:StaticBody2D

var exit_collision :CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false
	Dialogic.end_timeline()
	Game.is_in_menu = false
	Game.can_attack = true
	Game.is_in_village = false
	Game.player = player
	Game.input_enable = true
	MemoryShield.reset_counter()
	if must_clear and exit:
		for collision in exit.get_children():
			exit_collision = collision
		exit_collision.disabled = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if must_clear and get_tree().get_nodes_in_group("Enemies").size() == 0:
		_open_exit()

func _open_exit():
	if exit_barrier and exit:
		exit_barrier.call_deferred("queue_free")
		exit_collision.disabled = false

func _on_exit_body_entered(_body: Node2D) -> void:
	if room_type == Enums.RoomType.NORMAL or room_type == Enums.RoomType.BOSS:
		Game.cleaned_rooms += 1
	Game.input_enable = false
	if room_type == Enums.RoomType.BOSS:
		await get_tree().create_timer(0.01).timeout
		get_tree().change_scene_to_file("res://village/village.tscn")
		return
	
	await  get_tree().create_timer(0.01).timeout
	get_tree().change_scene_to_packed(RoomManager.get_next_room())
