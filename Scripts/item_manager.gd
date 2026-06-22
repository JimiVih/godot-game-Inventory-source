extends Area2D

var data: Resource = preload("res://Resources/Item/placeholder_items/item_1.tres")
#var data: Resource (un-comment this when an instance script instantiates item)

func _ready() -> void:
	$Icon.texture = data.icon

func _get_data() -> Resource:
	if data != null:
		return data
	else:
		print_debug("'data' variable is null. data: ", data)
		return
