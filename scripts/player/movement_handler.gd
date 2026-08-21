extends Node
class_name MovementHandler

var busy: bool
var slowed: bool
var lock_facing: bool
var slowed_speed = 75.0

@export var player: CharacterBody2D
@export var speed = 150.0
@export var interact_area: Area2D

@onready var facing = Vector2(1, 0)

func _physics_process(_delta: float) -> void:
	if (!player):
		print("no player")
		return
		
	if (busy):
		player.velocity = Vector2.ZERO
		player.move_and_slide()
		return
	
	var direction = Input.get_vector("left", "right", "up", "down")
	if (direction != Vector2(0, 0)):
		if (abs(direction.x) == 1 or abs(direction.y) == 1):
			if (!lock_facing): facing = direction
		
	var curr_speed = slowed_speed if slowed else speed
	player.velocity = direction * curr_speed

	if (interact_area):
		interact_area.position = facing * get_area_width(interact_area)

	player.move_and_slide()

func get_area_width(area: Area2D) -> float:
	if (!area):
		return 1.0 
		
	for a in area.get_children():
		if a is CollisionShape2D:
			if a.shape is RectangleShape2D:
				return a.shape.size.x
				
	return 1.0 
