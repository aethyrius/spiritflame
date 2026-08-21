extends Resource
class_name Item

enum e_type {
	RECOVERY,
	UTILITY,
	HAT
}

@export var id: String
@export var item_name: String
@export var description: String
@export var sprite: Texture
@export var type: e_type
@export var drop_scene: PackedScene
