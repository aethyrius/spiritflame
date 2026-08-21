extends Area2D
class_name InteractHandler

var can_interact: bool = true
var interact_buffer: bool = false

func _process(_delta: float) -> void:
	if (interact_buffer): can_interact = true
	if (can_interact and Input.is_action_just_pressed("interact")):
		if (!interact_buffer):
			var i = _closest_interactable()
			if (i != null): i.interact()
		interact_buffer = false
			
func _closest_interactable() -> Interactable:
	var interactables = get_overlapping_bodies()
	if (interactables.is_empty()): return null
	
	var best: Interactable
	var best_dist = -1
	for i in interactables:
		var dist = i.position.distance_to(position)
		if (dist > best_dist):
			best_dist = dist
			best = i as Interactable
	return best
	
	
	
