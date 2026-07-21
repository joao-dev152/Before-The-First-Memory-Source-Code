class_name ButtonTraduction
extends Button

func _ready() -> void:
	text = tr(text)

func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED:
		text = tr(text)
