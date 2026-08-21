extends RigidBody2D

@onready var health_component = $"HealthComponent"

func _ready() -> void:
	health_component.died.connect(_die)

func _die() -> void:
	queue_free()
