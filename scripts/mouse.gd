extends Node2D

#tamanhos do mouse
@export var menu_size := Vector2(2, 2)
@export var world_size := Vector2(5, 5)
#sensibilidade para controladores joystick
@export var sensitivity := 900.0

func _ready() -> void:
	global_position = get_global_mouse_position()

func _process(delta):
	#define a posição do mouse
	if not Options.using_controler:
		if Input.mouse_mode != Input.MOUSE_MODE_HIDDEN:
			Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
		global_position = get_global_mouse_position()
		MouseSwordControl.mouse_pos = global_position
	else:
		if Input.mouse_mode != Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
		var joy_vec := Vector2(Input.get_axis("joystick_mouse_left", "joystick_mouse_right"), Input.get_axis("joystick_mouse_up", "joystick_mouse_down"))
		var velocity = joy_vec * sensitivity * delta
		
		global_position += velocity
		MouseSwordControl.mouse_pos = global_position
	#torna global a posição do mouse

#define a escala do mouse
	if Game.is_in_menu:
		scale = menu_size
	else:
		scale = world_size

#muda o sprite do mouse dependendo da ação
	if Input.is_action_just_pressed("click_left"):
		$AnimatedSprite2D.play("click")
		
	elif Input.is_action_pressed("click_left"):
		$AnimatedSprite2D.play("hover")
	
	else:
		$AnimatedSprite2D.play("normal")
