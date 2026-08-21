extends Node2D
class_name HealthComponent

@export var health: float
@export var max_health: float
@export var can_damage: bool = true
@export var hit_cooldown: float = 0.75
var hit_timer: Timer

signal died

func _ready() -> void:
	hit_timer = Timer.new()
	hit_timer.timeout.connect(_set_can_damage)
	add_child(hit_timer)

func _set_can_damage() -> void:
	can_damage = true
	
func damage(value: float) -> void:
	if (!can_damage): return
	
	health -= value
	health = clamp(health, 0, max_health)
	print(name + ": New health = " + str(health))
	can_damage = false
	
	if (health <= 0):
		died.emit()	
		
	hit_timer.start(hit_cooldown)
