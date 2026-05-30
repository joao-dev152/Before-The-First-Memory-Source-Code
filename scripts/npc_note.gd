extends Control

@onready var name_label: Label = $"MarginContainer/HBoxContainer/name & category/name"
@onready var category: LabelTraduction = $"MarginContainer/HBoxContainer/name & category/category"
@onready var area_number: Label = $"MarginContainer/HBoxContainer/rescue area/HBoxContainer/area_number"
@onready var reward_holder: LabelTraduction = $MarginContainer/HBoxContainer/reward/holder
@onready var reward_value: Label = $MarginContainer/HBoxContainer/reward/reward_value
@onready var get_reward_btn: ButtonTraduction = $MarginContainer/get_reward_btn

var npc_name :String = "example name"
var npc_category_ptbr :String = "example category"
var npc_category_en :String = "example category"
var npc_category_es :String = "example category"
var area_number_int :int = 0
var reward_value_int :int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name_label.text = npc_name
	category.portuguese_text = npc_category_ptbr
	category.english_text = npc_category_en
	category.spanish_text = npc_category_es
	area_number.text = str("%03d" % area_number_int)
	reward_value.text = str("%03d" % reward_value_int)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
