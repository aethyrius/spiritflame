extends Node

var player: Player
var dialog_handler: DialogHandler
var item_database: ItemDatabase

var game_manager: GameManager

# Combat
enum e_elements {
	NONE = 1,
	WATER,
	EARTH,
	FIRE,
	AIR,
	SPIRIT
}
