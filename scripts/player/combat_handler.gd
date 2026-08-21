extends Node2D
class_name CombatHandler

var curr_elem: Globals.e_elements = Globals.e_elements.NONE
var allowed_elems: Array[Globals.e_elements]
var curr_combat: CombatScript
var can_attack: bool = true
var attacking: bool

@export var combat_scripts: Array[Script]

@onready var cb_script_child = $"CombatScript"

func _ready() -> void:
	allowed_elems.append(Globals.e_elements.NONE)
	allowed_elems.append(Globals.e_elements.FIRE)


	change_element(Globals.e_elements.NONE)

func change_element(elem: Globals.e_elements) -> void:	
	curr_elem = elem
	cb_script_child.set_script(combat_scripts[elem])
	curr_combat = cb_script_child as CombatScript 
	if (curr_combat): curr_combat.combat = self
	print("Current element: " + Globals.e_elements.find_key(elem))

func _process(_delta: float) -> void:
	if (!curr_combat or !can_attack): return
	if (!curr_elem in allowed_elems): return
		
	if (Input.is_action_just_pressed("primary")):
		if (!attacking):
			curr_combat.primary()
	elif (Input.is_action_just_pressed("secondary")):
		if (!attacking):
			curr_combat.secondary()
		
	if (Input.is_action_just_released("primary")):
		curr_combat.primary_release()
	elif (Input.is_action_just_released("secondary")):
		curr_combat.secondary_release()
	
	var next_elem
	var next_idx = allowed_elems.find(curr_elem) + 1
	if (next_idx > allowed_elems.size() - 1):
		next_elem = allowed_elems[0]
	else:
		next_elem = allowed_elems[next_idx]
	
	if (Input.is_action_just_pressed("switch_element")):
		print("Changing to element " + str(next_elem))
		change_element(next_elem)
	
	var elem = Globals.e_elements
	if (Input.is_action_just_pressed("element_1")):
		if (combat_scripts[elem.NONE] != null): change_element(elem.NONE)
	elif (Input.is_action_just_pressed("element_2")):
		if (combat_scripts[elem.WATER] != null): change_element(elem.WATER)
	elif (Input.is_action_just_pressed("element_3")):
		if (combat_scripts[elem.EARTH] != null): change_element(elem.EARTH)
	elif (Input.is_action_just_pressed("element_4")):
		if (combat_scripts[elem.FIRE] != null): change_element(elem.FIRE)
	elif (Input.is_action_just_pressed("element_5")): 
		if (combat_scripts[elem.AIR] != null): change_element(elem.AIR)
	elif (Input.is_action_just_pressed("element_6")):
		if (combat_scripts[elem.SPIRIT] != null): change_element(elem.SPIRIT)
	
