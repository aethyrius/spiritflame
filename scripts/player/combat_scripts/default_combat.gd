extends CombatScript

const slash_scene = preload("res://scenes/projectiles/slash.tscn")

var slash: AreaProjectile

func primary() -> void:
	if (slash): return
	
	slash = slash_scene.instantiate()
	slash.caster = Globals.player
	slash.global_position = Globals.player.movement_handler.facing * 16
	if (abs(Globals.player.movement_handler.facing.y) == 1):
		slash.rotate(PI/2 * Globals.player.movement_handler.facing.y)
	add_child(slash)
	
func secondary() -> void:
	pass

func primary_release() -> void:
	pass
	
func secondary_release() -> void:
	pass
