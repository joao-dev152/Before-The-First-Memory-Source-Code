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
	#chama a verificação dos amuletos de sinergia
	_synergy_manager()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click_left") and Game.can_attack and action_amulet:
		_spawn_attack()
	
	#clique direito(amuleto de habilidade)
	if event.is_action_pressed("click_right") and Game.can_attack and skill_amulet and Game.player:
		#chama as funções no player
		_use_skills()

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
		"lost_ice":
			#não trabalhamos a lógica deste amuleto aqui
			pass

func _use_skills():
	if not Game.input_enable:
		return
	
	Game.player.call("use_skills")
	Game.player.call(skill_amulet.skill_callabe)

func _spawn_attack():
	if not Game.input_enable:
		return
	
	#chama ações de click pos
	if action_amulet.action_type == Enums.ActionType.CLICK_POS:
		#cria a instância do ataque e instancia
		var action_instance := action_amulet.action_scene.instantiate()
		get_tree().current_scene.add_child(action_instance)
		#a posição global do ataque é igual a posição no mundo do mouse
		var world_pos := get_canvas_transform().affine_inverse() * mouse_pos
		action_instance.global_position = world_pos
	elif action_amulet.action_type == Enums.ActionType.PROJECTILES:
		#cria a instância do ataque e instancia
		var action_instance := action_amulet.action_scene.instantiate()
		get_tree().current_scene.add_child(action_instance)
		#a posição global do ataque é igual a posição do player e a posição do clique é igual a posição do mouse no mundo
		action_instance.global_position = Game.player.global_position
		action_instance.click_pos = get_canvas_transform().affine_inverse() * mouse_pos
