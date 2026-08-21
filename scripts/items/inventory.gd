extends Node2D
class_name PlayerInventory

var items: Array[Item]

func give_item(item: Item) -> void:
	items.append(item)
	print("Given player item: " + item.id)
