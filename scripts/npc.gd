extends Interactable
class_name NPC

@export var data: NPC_Data
signal reached

func go_to_destination(dest: Vector2, speed: float) -> void:
	var distance = global_position.distance_to(dest)
	
	var pos_tween = create_tween()
	pos_tween.tween_property(self, "global_position", 
	Globals.game_manager.current_room.grid_to_global(dest), distance / speed)
	pos_tween.connect("finished", arrived)

func arrived() -> void:
	reached.emit()
	print("I'm here!")

func interact() -> void:
	Globals.dialog_handler.initiate_dialog(data.default_dialog)

func set_busy(busy: bool):
	if (busy):
		print(name + " is now busy")
	else:
		print(name + " is no longer busy")
		
