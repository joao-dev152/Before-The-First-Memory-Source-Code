class_name NPC_default
extends Node2D

@onready var fade_prompt: AnimationPlayer = $"fade-prompt"
@onready var prompt: Sprite2D = $prompt
@onready var prompt_joystick: Sprite2D = $"prompt-joystick"
@onready var sprite: Sprite2D = $sprite
@onready var animation_tree: AnimationTree = $AnimationTree

var location : Enums.PossibleLocations
var texture : CompressedTexture2D
var resource : NPC_resource
var dialogue : String

var direction_to_player := Vector2.ZERO
var player_is_in = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_verify_status_and_update()
	Game.npcs_updated.connect(_verify_status_and_update)
	
	sprite.texture = texture
	_verify_controler_and_update_prompt()
	
	if Game.player:
		direction_to_player = global_position.direction_to(Game.player.global_position)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	sprite.texture = texture
	_verify_controler_and_update_prompt()
	
	if Game.player:
		var direction = global_position.direction_to(Game.player.global_position)
		direction.y *= -1
		animation_tree["parameters/default/blend_position"] = direction
	
	if Game.player:
		direction_to_player = global_position.direction_to(Game.player.global_position)
	
	if player_is_in and Input.is_action_just_pressed("interact"):
		Game.input_enable = false
		Game.can_attack = false
		
		Dialogic.start(dialogue)

func _verify_controler_and_update_prompt():
	if Options.using_controler:
		prompt.hide()
		prompt_joystick.show()
	else:
		prompt.show()
		prompt_joystick.hide()

func _verify_status_and_update():
	if location == Enums.PossibleLocations.FOREST and Game.rescued_npcs.has(resource):
		get_parent().queue_free()
	if location == Enums.PossibleLocations.VILLAGE and Game.helped_npcs.has(resource):
		get_parent().queue_free()

func _on_dialog_trigger_body_entered(_body: Node2D) -> void:
	player_is_in = true
	fade_prompt.play("show-prompt")

func _on_dialog_trigger_body_exited(_body: Node2D) -> void:
	player_is_in = false
	fade_prompt.play("hide-prompt")
