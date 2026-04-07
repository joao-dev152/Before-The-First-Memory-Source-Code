extends Node

func get_loot():
	var possible_loot := []
	
	for loot in Game.all_amulets:
		if loot == null:
			continue
		
		if Game.collected_amulets.has(loot):
			continue
		
		if Game.progress < loot.min_progress:
			continue
		
		possible_loot.append(loot)
	
	if possible_loot.is_empty():
		return null
		
	
	return pick_weighted_loot_seeded(possible_loot)

func pick_weighted_loot(loots):

	var total_weight = 0
	
	for loot in loots:
		total_weight += loot.weight

	var rng = randi_range(0, total_weight - 1)

	for loot in loots:
		
		rng -= loot.weight
		
		
		if rng < 0:
			return loot

func pick_weighted_loot_seeded(loots):
	var total_weight = 0
	
	for loot in loots:
		total_weight += loot.weight

	var roll = Game.rng.randi_range(0, total_weight - 1)

	for loot in loots:
		
		roll -= loot.weight
		
		if roll < 0:
			return loot
