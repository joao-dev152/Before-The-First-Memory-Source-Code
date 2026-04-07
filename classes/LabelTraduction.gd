class_name LabelTraduction
extends Label

@export var portuguese_text:String
@export var english_text:String
@export var spanish_text:String

func _process(_delta: float) -> void:
	match Options.languages:
		Enums.Languages.PORTUGUESE:
			text = portuguese_text
		Enums.Languages.ENGLISH:
			text = english_text
		Enums.Languages.SPANISH:
			text = spanish_text
