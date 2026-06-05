extends CharacterBody2D
class_name MovementHandler

@export var speed = 150.0

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed

	move_and_slide()
