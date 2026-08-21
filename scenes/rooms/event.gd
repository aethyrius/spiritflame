extends Resource
class_name Event

func invoke(data = null) -> void:
	_execute(data)

func _execute(_data) -> void:
	push_warning("Invoke called, but _execute() is not implemented")
