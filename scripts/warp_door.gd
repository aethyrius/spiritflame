extends Area2D
class_name Door

@export var destination: RoomData
@export var dest_door: String
var entered: bool = false

func _on_body_entered(body: Node2D) -> void:	
	if (Globals.game_manager.current_room.data == destination): return

	if (!entered and body.is_in_group("player")):
		print("entered " + name)
		Globals.game_manager.door_id = dest_door
		Globals.game_manager.load_room(destination.path)
		entered = true

func _on_body_exited(body: Node2D) -> void:
	if (Globals.game_manager.current_room.data == destination): return
	
	if (body.is_in_group("player")):
		print("exited " + name)
		entered = false
