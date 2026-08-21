extends Node2D
class_name Player

@export var interact_handler: InteractHandler
@export var combat_handler: CombatHandler
@export var movement_handler: MovementHandler
@export var inventory: PlayerInventory

func _ready() -> void:
	Globals.player = self

func set_busy(value: bool) -> void:
	if value == false:
		movement_handler.busy = false
		interact_handler.can_interact = true
		interact_handler.interact_buffer = true
		combat_handler.can_attack = true
	else:
		movement_handler.busy = true
		interact_handler.can_interact = false
		combat_handler.can_attack = false
		
