class_name SlotButton
extends Button

@export var amulet:Amulets
@export var type:Enums.AmuletType = Enums.AmuletType.ACTION

func _process(_delta: float) -> void:
	if amulet == null:
		return
	
	match type:
		Enums.AmuletType.ACTION:
			if MouseSwordControl.action_amulet != null and amulet == MouseSwordControl.action_amulet:
				disabled = true
				text = ""
				icon = amulet.icon
				return
		Enums.AmuletType.SKILL:
			if MouseSwordControl.skill_amulet != null and amulet == MouseSwordControl.skill_amulet:
				disabled = true
				text = ""
				icon = amulet.icon
				return
		Enums.AmuletType.SYNERGY:
			if MouseSwordControl.synergy_amulet != null and amulet == MouseSwordControl.synergy_amulet:
				disabled = true
				text = ""
				icon = amulet.icon
				return
	
	if Game.all_amulets.has(amulet) and Game.collected_amulets.has(amulet):
		disabled = false
		text = ""
		icon = amulet.icon
