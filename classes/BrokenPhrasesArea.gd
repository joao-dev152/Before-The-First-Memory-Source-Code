class_name BrokenPhrasesArea
extends Area2D

@export var label : Label

var label_default_pos : Vector2
var label_up_pos : Vector2

func _ready() -> void:
	label_default_pos = label.global_position
	label_up_pos = label_default_pos + Vector2(0.0, 5.0)
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	label.modulate = Color.TRANSPARENT

func _on_body_entered(_body):
	var fade_in_tween := create_tween().set_ease(Tween.EASE_IN)
	
	fade_in_tween.tween_property(label, "global_position", label_up_pos, 0.5)
	fade_in_tween.set_parallel().tween_property(label, "modulate", Color.WHITE, 0.3)

func _on_body_exited(_body):
	var fade_out_tween := create_tween().set_ease(Tween.EASE_OUT)
	
	fade_out_tween.tween_property(label, "global_position", label_default_pos, 0.3)
	fade_out_tween.set_parallel().tween_property(label, "modulate", Color.TRANSPARENT, 0.3)
