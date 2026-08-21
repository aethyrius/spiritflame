extends Event

@export var destination1: Vector2
@export var speed1: float

func execute(data) -> void:
	Globals.player.set_busy(true)
	var npc = data as NPC
	npc.go_to_destination(destination1, speed1) 
	await npc.reached
	Globals.dialog_handler.initiate_dialog("cave_dialog_0")
