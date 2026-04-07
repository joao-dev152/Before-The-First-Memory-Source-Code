class_name CheckBoxTraduction
extends CheckBox
#textos dos botões
@export var portuguese_text: String
@export var english_text: String
@export var spanish_text: String

func _process(_delta: float) -> void:
	#escolhe o texto correspondente ao idioma atual
	match Options.languages:
		Enums.Languages.PORTUGUESE:
			text = portuguese_text
		Enums.Languages.ENGLISH:
			text = english_text
		Enums.Languages.SPANISH:
			text = spanish_text
