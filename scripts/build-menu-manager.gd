extends CanvasLayer

const KEYBOARD_PROMPT : Rect2 = Rect2(304.0, 160.0, 16.0, 16.0)
const CONTROLLER_PROMPT : Rect2 = Rect2(96.0, 0.0, 16.0, 16.0)

@onready var texture_rect: TextureRect = $prompt/HBoxContainer/TextureRect

func _ready() -> void:
	Options.controller_changed.connect(_update_prompt)
	_update_prompt()

func _update_prompt():
	if Options.using_controler:
		texture_rect.texture.region = CONTROLLER_PROMPT
	else:
		texture_rect.texture.region = KEYBOARD_PROMPT
