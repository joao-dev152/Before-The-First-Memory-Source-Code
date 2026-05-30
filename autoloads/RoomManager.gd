extends Node

var all_rooms = [
	preload("res://ROOMs/room_01.tscn"),
	preload("res://ROOMs/room_02.tscn"),
	preload("res://ROOMs/room_03.tscn"),
	preload("res://ROOMs/room_04.tscn"),
	preload("res://ROOMs/room_05.tscn"),
	preload("res://ROOMs/room_06.tscn"),
	preload("res://ROOMs/room_07.tscn"),
	preload("res://ROOMs/room_08.tscn")
]

func change():
	get_tree().change_scene_to_packed(get_next_room())

func get_next_room():
	var boss_rooms = []
	var normal_rooms = []
	
	for packed_room in all_rooms:
		var room_instance = packed_room.instantiate()
		
		if Game.progress >= room_instance.min_progress and Game.progress <= room_instance.max_progress:
			if room_instance.room_type == Enums.RoomType.BOSS:
				if room_instance.boss_id in Game.defeated_bosses:
					room_instance.queue_free()
					continue
				else:
					boss_rooms.append(packed_room)
					room_instance.queue_free()
					continue
			normal_rooms.append(packed_room)
		
		room_instance.queue_free()
	
	if Game.cleaned_rooms >= Game.room_to_boss and boss_rooms.size() > 0:
		return boss_rooms.pick_random()
	
	var chosen_room = pick_weighted_room_seeded(normal_rooms)
	
	if normal_rooms.size() > Game.recent_limit:
		while chosen_room in Game.recent_rooms:
			chosen_room = normal_rooms.pick_random()
	
	Game.recent_rooms.append(chosen_room)
	
	if Game.recent_rooms.size() > Game.recent_limit:
		Game.recent_rooms.pop_front()
	
	return chosen_room

func pick_weighted_room_seeded(rooms):

	var total_weight = 0
	
	for room in rooms:
		var room_instance = room.instantiate()
		total_weight += room_instance.weight
		room_instance.queue_free()

	var roll = Game.rng.randi_range(0, total_weight - 1)

	for room in rooms:
		var room_instance = room.instantiate()
		
		roll -= room_instance.weight
		
		room_instance.queue_free()
		
		if roll < 0:
			return room
