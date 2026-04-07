extends CanvasLayer

#representa o holder e a label
@onready var holder: ColorRect = $Control/holder
@onready var boss_name_label: Label = $Control/holder/boss_name

func _ready() -> void:
	#muda a posição do holder e esconde o nó
	holder.position.x = -500
	hide()

func appear_with_name(boss_name:String):
	#mostra o nó e define o texto na label
	show()
	boss_name_label.text = boss_name
	#faz a animação de aparecer na tela
	var tween = create_tween()
	tween.tween_property(holder, "position:x", 0, 0.6).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	#após alguns segundos faz a animação de sair da tela e esconder o nó
	await get_tree().create_timer(2.0).timeout
	var tween_out = create_tween()
	tween_out.tween_property(holder, "position:x", -500, 0.5).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	hide()
