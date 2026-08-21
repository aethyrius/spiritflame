extends Room

func handle_events() -> void:
	#await get_tree().create_timer(3.0).timeout
	var npc: NPC = get_npc("peasant")
	data.events["event1"].execute(npc)
