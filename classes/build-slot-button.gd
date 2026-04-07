class_name BuildSlotButton
extends Button

#o tipo de amuleto do 
@export var type: Enums.AmuletType = Enums.AmuletType.ACTION

func _process(_delta: float) -> void:
	#define o texto e o estado do botão dependendo de ter um amuleto daquele tipo equipado ou não
	match type:
		Enums.AmuletType.ACTION:
			if MouseSwordControl.action_amulet != null:
				disabled = false
				text = ""
				icon = MouseSwordControl.action_amulet.icon
			else:
				disabled = true
				text = "."
				icon = null
		Enums.AmuletType.SKILL:
			if MouseSwordControl.skill_amulet != null:
				disabled = false
				text = ""
				icon = MouseSwordControl.skill_amulet.icon
			else:
				disabled = true
				text = "."
				icon = null
		Enums.AmuletType.SYNERGY:
			if MouseSwordControl.synergy_amulet != null:
				disabled = false
				text = ""
				icon = MouseSwordControl.synergy_amulet.icon
			else:
				disabled = true
				text = "."
				icon = null
