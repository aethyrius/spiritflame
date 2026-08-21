extends Node2D
class_name ItemDatabase

const ITEMS_DIR = "res://items//"

var _database: Dictionary = {}

func _ready() -> void:
	Globals.item_database = self
	_load_all_items()
	
func _load_all_items() -> void:
	var dir = DirAccess.open(ITEMS_DIR)
	if (!dir): return
	
	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if !dir.current_is_dir() and file_name.ends_with(".tres"):
			var full_path = ITEMS_DIR + file_name
			var item = load(full_path) as Item
			
			if item and item.id != "":
				_database[item.id] = item
			else:
				push_warning("Failed to index item resource: " + file_name + " (Missing ID)")
				
		file_name = dir.get_next()
	dir.list_dir_end()
	print("ItemDatabase: Successfully indexed ", _database.size(), " items.")

func get_item_by_id(id: String) -> Item:
	if (_database.has(id)):
		return _database[id].duplicate()
	return null
	
