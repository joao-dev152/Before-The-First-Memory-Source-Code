extends Node2D

#posição do mouse independente da plataforma
var mouse_pos : Vector2

#amuletos equipados
var action_amulet : ActionAmulet = load("res://amulets/ActionAmulets/explosion_amulet.tres") as ActionAmulet
var skill_amulet: SkillAmulet = null
var synergy_amulet: SynergyAmulet = null

#variáveis sobre amuletos de sinergia
var static_charge_ready := false

#chama as funções
func _process(_delta: float) -> void:
	#chama os controles do mouse
	#pc_controls()
	#chama a verificação dos amuletos de sinergia
	_synergy_manager()

#controles no pc com teclado e mouse ou com controladores joystick
func pc_controls():
	#clique esquerdo(amuleto de ação)
	if Input.is_action_just_pressed("click_left") and Game.is_in_world and action_amulet != null:
		#cria a instância do ataque e instancia
		var action_instance := action_amulet.action_scene.instantiate()
		get_tree().current_scene.add_child(action_instance)
		#a posição global do ataque é igual a posição do mouse
		action_instance.global_position = mouse_pos
	
	#clique direito(amuleto de habilidade)
	if Input.is_action_just_pressed("click_right") and Game.is_in_world and skill_amulet != null and Game.player != null:
		#chama as funções no player
		Game.player.call("use_skills")
		Game.player.call(skill_amulet.skill_callabe)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click_left") and Game.is_in_world and action_amulet:
		_spawn_attack()
	
	#clique direito(amuleto de habilidade)
	if event.is_action_pressed("click_right") and Game.is_in_world and skill_amulet and Game.player:
		#chama as funções no player
		Game.player.call("use_skills")
		Game.player.call(skill_amulet.skill_callabe)

#gerenciador de sinergias
func _synergy_manager():
	#verifica a existência do amuleto de sinergia
	#e torna static_charge_ready como falso
	if synergy_amulet == null:
		static_charge_ready = false
		return
	
	#verifica qual o amuleto usado no momento e executa os buffs
	match synergy_amulet.id:
		"static_charge":
			#não trabalhamos a lógica deste amuleto aqui
			pass

func _spawn_attack():
	#cria a instância do ataque e instancia
	var action_instance := action_amulet.action_scene.instantiate()
	get_tree().current_scene.add_child(action_instance)
	#a posição global do ataque é igual a posição no mundo do mouse
	var world_pos := get_canvas_transform().affine_inverse() * mouse_pos
	action_instance.global_position = world_pos
