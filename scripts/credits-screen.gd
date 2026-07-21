extends ScrollContainer

@onready var text: RichTextLabel = $MarginContainer/text
@onready var margin_container: MarginContainer = $MarginContainer

@export_range(1, 100000, 0.1) var scroll_time := 1
@export_range(0, 100000, 0.1) var margin_increment := 0

func _ready() -> void:
	var tween := create_tween()
	
	await get_tree().create_timer(0.01).timeout
	
	var text_box_size := text.size.y
	var window_size := DisplayServer.window_get_size().y
	margin_container.add_theme_constant_override("margin_top", window_size + margin_increment)
	margin_container.add_theme_constant_override("margin_bottom", window_size + margin_increment)
	
	var scroll_amount = ceil(text_box_size * 3/4 + window_size * 2 + margin_increment)
	
	tween.tween_property(
		self,
		"scroll_vertical",
		scroll_amount,
		scroll_time
	)
	
	tween.play()
	
	await tween.finished
	await get_tree().create_timer(1.0).timeout
	
	get_tree().change_scene_to_file("res://Menu/tittle.tscn")

func _on_text_meta_clicked(meta: Variant) -> void:
	OS.shell_open(meta)
