extends Interactable

@export var id: String

func interact() -> void:
	Globals.dialog_handler.initiate_dialog(id)
