extends Control
class_name DialogHandler

const dialog_path: String = "res://dialog_sheet.json"
var dialog: Dictionary
var curr_dialog: Dictionary
var tween: Tween

@export var chars_per_sec = 40.0
@export var main_box: Label

func _process(_delta: float) -> void:
	if (curr_dialog and Input.is_action_just_pressed("interact")):
		if (curr_dialog.next_id != "none"):
			initiate_dialog(curr_dialog.next_id)
		else:
			close_dialog()

func _ready() -> void:
	Globals.dialog_handler = self
	load_dialog_json(dialog_path)
	
func load_dialog_json(file_path: String) -> void:
	if (!FileAccess.file_exists(file_path)):
		print("File not found")
		dialog = {}
		
	var file = FileAccess.open(file_path, FileAccess.READ)
	var json_string = file.get_as_text()
	file.close()
	
	var data = JSON.parse_string(json_string)
	dialog = data as Dictionary

func initiate_dialog(id: String) -> void:
	main_box.visible = true
	Globals.player.set_busy(true)
	
	if (!dialog.has(id)):
		print("Invalid dialog ID")
		close_dialog()
		return
	
	_main_box_visuals(id)	
	
func _main_box_visuals(id: String) -> void:
	if (tween and tween.is_running()): tween.stop()
	tween = create_tween()
	main_box.visible_ratio = 0.0
	curr_dialog = dialog[id]
	tween.tween_property(main_box, "visible_ratio", 1.0, curr_dialog.dialog.length() / chars_per_sec)
	main_box.text = curr_dialog.dialog

func close_dialog() -> void:
	curr_dialog = {}
	Globals.player.set_busy(false)
	main_box.visible = false
	main_box.text = ""
