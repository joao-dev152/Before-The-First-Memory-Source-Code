extends Node2D

@export var room_type : Enums.RoomType
@export var min_progress : int
@export var max_progress : int
@export var must_clear : bool
@export var boss_id : String
@export var weight := 10
@export var player: Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false
	Game.is_in_world = true
	Game.player = player
	Game.input_enable = true
	if must_clear:
		$exit/collision.disabled = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if must_clear and get_tree().get_nodes_in_group("Enemies").size() == 0:
		_open_exit()

func _open_exit():
	if $"exit-barrier" != null and $exit != null:
		$"exit-barrier".queue_free()
		$exit/collision.disabled = false


func _on_exit_body_entered(_body: Node2D) -> void:
	if room_type == Enums.RoomType.NORMAL or room_type == Enums.RoomType.BOSS:
		Game.cleaned_rooms += 1
	Game.input_enable = true
	get_tree().change_scene_to_packed(RoomManager.get_next_room())
