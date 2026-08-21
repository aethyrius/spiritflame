extends CombatScript

const fire_breath_scene = preload("res://scenes/projectiles/fire_breath.tscn")
const fireball_scene = preload("res://scenes/projectiles/lingering_fireball.tscn")

var fire_breath: AreaProjectile
var linear_facing: Vector2
var charged: bool
var charge_timer: Timer

func _init() -> void:
	charge_timer = Timer.new()
	add_child(charge_timer)

func primary() -> void:
	combat.attacking = true
	Globals.player.movement_handler.slowed = true
	
	fire_breath = fire_breath_scene.instantiate()
	fire_breath.caster = Globals.player

	Globals.player.movement_handler.lock_facing = true
	fire_breath.global_position = Globals.player.movement_handler.facing * 25
	if (abs(Globals.player.movement_handler.facing.y) == 1):
		fire_breath.rotate(PI/2 * Globals.player.movement_handler.facing.y)
	
	add_child(fire_breath)

func secondary() -> void:
	print("charging")
	charge_timer.start(1.0)
	
	if (!charge_timer.timeout.is_connected(_set_charged)):
		charge_timer.timeout.connect(_set_charged)

func _set_charged() -> void:
	print("charged")
	charged = true

func primary_release() -> void:
	if (fire_breath):
		combat.attacking = false
		Globals.player.movement_handler.slowed = false
		Globals.player.movement_handler.lock_facing = false
		fire_breath.queue_free()

func secondary_release() -> void:
	charge_timer.stop()
	if (!charged): return

	var fireball: AreaProjectile = fireball_scene.instantiate()
	fireball.caster = Globals.player
	fireball.global_position = Globals.player.movement_handler.global_position
	fireball.launch(Globals.player.movement_handler.facing)
	get_tree().get_root().add_child(fireball)
	
	charged = false
