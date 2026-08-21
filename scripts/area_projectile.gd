extends Area2D
class_name AreaProjectile

@export var damage_value: int = 5
@export var speed: float = 200.0
@export var friction: float = 0.95
@export var despawn_time: float
@export var destroy_on_hit: bool

var velocity: Vector2
var caster: Node2D
var enemies: Array[HealthComponent]

func _ready() -> void:
	if (despawn_time > 0):
		await get_tree().create_timer(despawn_time).timeout
		queue_free()

func _physics_process(delta: float) -> void:
	position += velocity * delta
	velocity *= friction
	
	for e in enemies:
		e.damage(damage_value)
		if (destroy_on_hit): queue_free()

func _on_body_entered(body: Node2D) -> void:
	if (body == caster): return
	if (body == self): return
	
	var health = body.get_node_or_null("HealthComponent")
	if (health): enemies.append(health)
	
func _on_body_exited(body: Node2D) -> void:
	enemies.erase(body.get_node_or_null("HealthComponent"))

func launch(direction: Vector2) -> void:
	velocity = direction * speed
