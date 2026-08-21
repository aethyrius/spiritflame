extends StaticBody2D

@onready var health_component = $"HealthComponent"
@onready var item_drop_id: String = "0"

func _ready() -> void:
	health_component.died.connect(_break)

func _break() -> void:
	var drop = Globals.item_database.get_item_by_id(item_drop_id)
	Globals.player.inventory.give_item(drop)
	queue_free()
