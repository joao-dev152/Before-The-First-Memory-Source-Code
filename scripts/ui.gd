extends CanvasLayer

@onready var progress_bar: ProgressBar = $"Control/Left-UI/VBoxContainer/player-life/ProgressBar"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	progress_bar.value = Game.player_life
