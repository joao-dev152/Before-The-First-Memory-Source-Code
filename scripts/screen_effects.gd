extends CanvasLayer

@onready var danger_vignette: ColorRect = $DangerVignette
var active_tween: Tween

func _ready() -> void:
	# Garante que o material seja único para este objeto
	danger_vignette.material = danger_vignette.material.duplicate()
	danger_vignette.show() # Deixamos sempre "show", controlamos pelo shader
	danger_vignette.material.set_shader_parameter("intensity", 0.0)

func _process(_delta: float) -> void:
	if !Game.is_in_world:
		_fade_to_zero()
		return
	if Engine.time_scale == 0.15:
		danger_vignette.material.set_shader_parameter("intensity", 0.0)
		return
	
	
	# Lógica de Gatilho
	if Game.player_life <= 25:
		if active_tween == null or not active_tween.is_running():
			start_danger_pulse()
	elif Game.player_life > 25:
		if active_tween != null and active_tween.is_running():
			_fade_to_zero()

func start_danger_pulse():
	if active_tween:
		active_tween.kill()
	active_tween = create_tween()
	
	# Animação de "Ida e Volta" (Pulsação)
	active_tween.tween_property(danger_vignette.material, "shader_parameter/intensity", 0.8, 0.6).set_trans(Tween.TRANS_SINE)
	active_tween.tween_property(danger_vignette.material, "shader_parameter/intensity", 0.2, 0.6).set_trans(Tween.TRANS_SINE)
	
	# Em vez de set_loops, chamamos a função de novo ao terminar se a vida continuar baixa
	active_tween.finished.connect(func(): 
		if Game.player_life <= 25: start_danger_pulse()
	, CONNECT_ONE_SHOT)

func _fade_to_zero():
	if active_tween:
		active_tween.kill()
	active_tween = create_tween()
	# Suavemente volta para o invisível
	active_tween.tween_property(danger_vignette.material, "shader_parameter/intensity", 0.0, 0.4).set_trans(Tween.TRANS_SINE)
