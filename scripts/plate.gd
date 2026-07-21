class_name PlateInstance
extends Area2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var fade_prompt: AnimationPlayer = $"fade-prompt"
@onready var prompt_joystick: Sprite2D = $"prompt-joystick"
@onready var prompt: Sprite2D = $prompt

#variáveis de visual e texto
@export var plate_type:Enums.Platetypes
@export var dialogue_name: String

var player_is_in := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_update_prompt()
	Options.controller_changed.connect(_update_prompt)
	
	match plate_type:
		Enums.Platetypes.PLATE_WOOD:
			sprite_2d.region_rect = Rect2(16, 112, 16, 32)
		Enums.Platetypes.PLATE_STONE1:
			sprite_2d.region_rect = Rect2(32, 112, 16, 32)
		Enums.Platetypes.PLATE_STONE2:
			sprite_2d.region_rect = Rect2(48, 112, 16, 32)
		Enums.Platetypes.PLATE_STONE3:
			sprite_2d.region_rect = Rect2(64, 112, 16, 32)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact") and player_is_in and Dialogic.current_timeline == null:
		Dialogic.start(dialogue_name)

func _update_prompt():
	if Options.using_controler:
		prompt.hide()
		prompt_joystick.show()
	else:
		prompt.show()
		prompt_joystick.hide()

func _on_body_entered(_body: Node2D) -> void:
	player_is_in = true
	fade_prompt.play("show-prompt")

func _on_body_exited(_body: Node2D) -> void:
	player_is_in = false
	fade_prompt.play("hide-prompt")
	Dialogic.end_timeline()
