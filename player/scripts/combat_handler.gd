extends Node2D
class_name CombatHandler

func primary() -> void:
	print("primary")
	
func secondary() -> void:
	print("secondary")

func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("primary")):
		primary()
	elif (Input.is_action_just_pressed("secondary")):
		secondary()
