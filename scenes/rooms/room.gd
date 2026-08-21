extends Node
class_name Room

@export var data: RoomData

@onready var doors = $"Doors"
var tile_map: TileMapLayer
var npcs: Dictionary[String, NPC] = {}

func _ready() -> void:
	tile_map = Globals.game_manager.current_room.get_node("TileMapLayer")
	Globals.player.reparent(self, false)
	set_player_pos()
	
	for npc in data.npc_data:
		spawn_npc(npc)
		
	handle_events()
	
func set_player_pos() -> void:
	print(Globals.game_manager.door_id)
	
	if Globals.game_manager.door_id != "":
		var door: Door = doors.get_node_or_null(Globals.game_manager.door_id)
		if (door):
			door.entered = true
			Globals.player.position = door.global_position
			return
			
	Globals.player.position = grid_to_global(data.player_spawn_pos)

func grid_to_global(grid_pos: Vector2) -> Vector2:
	if (!tile_map):
		push_error("No tile map")
		return Vector2.ZERO
		
	var local_pos = tile_map.map_to_local(grid_pos)
	return tile_map.to_global(local_pos)

func spawn_npc(new_data: NPC_Data):
	if new_data.scene_path.is_empty():
		push_error("NPC path is empty for ID: " + new_data.npc_id)
		return
		
	var loaded_scene = load(new_data.scene_path)
	if not loaded_scene:
		push_error("Could not load NPC scene at path: " + new_data.scene_path)
		return
		
	var npc_node = loaded_scene.instantiate() as NPC
	npc_node.data = new_data
	
	var npc_pos = grid_to_global(new_data.spawn_pos)
	npc_node.global_position = npc_pos
	
	add_child(npc_node)
	register_npc(new_data.npc_id, npc_node)

func register_npc(npc_id: String, npc_node: NPC) -> void:
	if npc_id.is_empty():
		push_error("Attempted to register an NPC with an empty ID!")
		return
	npcs[npc_id] = npc_node

func unregister_npc(npc_id: String) -> void:
	npcs.erase(npc_id)

func get_npc(npc_id: String) -> NPC:
	return npcs[npc_id]
	
func handle_events() -> void:
	pass
