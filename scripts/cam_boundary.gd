extends Area2D

@onready var coll: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	update_camera_limits()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		update_camera_limits()

func update_camera_limits() -> void:
	var extents = coll.shape.size / 2
	var room_position = coll.global_position
	
	var left = room_position.x - extents.x
	var right = room_position.x + extents.x
	var top = room_position.y - extents.y
	var bottom = room_position.y + extents.y
	
	var camera = get_tree().get_first_node_in_group("camera")
	if camera is Camera2D:
		camera.limit_left = int(left)
		camera.limit_right = int(right)
		camera.limit_top = int(top)
		camera.limit_bottom = int(bottom)
