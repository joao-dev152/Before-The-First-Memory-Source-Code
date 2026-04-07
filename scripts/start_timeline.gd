extends Node2D

@export var timeline_name : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	@warning_ignore("unused_variable")
	var language: String
	match Options.languages:
		Enums.Languages.PORTUGUESE:
			language = "-PtBr"
		Enums.Languages.ENGLISH:
			language = "-english"
		Enums.Languages.SPANISH:
			language = "-spanish"
	Dialogic.start(timeline_name + language)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
