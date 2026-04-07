class_name PlayerAttack
extends Area2D

#define o dano padrão
var damage := 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#aplica a sinergia ativa e adiciona o nó ao grupo ataques
	_apply_synergy_actives()
	add_to_group("Attacks")

func _apply_synergy_actives():
	#aplica a carga estática
	if MouseSwordControl.static_charge_ready:
		scale *= 2.0
		damage *= 2
		modulate = Color(1.5, 1.5, 0.5)
		MouseSwordControl.static_charge_ready = false
