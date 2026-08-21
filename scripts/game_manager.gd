extends Node
class_name GameManager

#var player_stats = {
	#"hp": 100,
	#"max_hp": 100,
	#"inventory": []
#}

@export var starting_room: RoomData
var current_room: Room
var door_id: String

func _ready() -> void:
	Globals.game_manager = self
	load_room(starting_room.path)

func load_room(scene_path: String):
	var old_room = current_room
	var room_scene = load(scene_path)
	current_room = room_scene.instantiate()
	get_tree().current_scene.add_child.call_deferred(current_room)
	
	if (old_room): old_room.queue_free()
