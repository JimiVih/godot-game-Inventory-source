extends Resource
class_name InventoryData

@export var invSize: int
@export var items: Array[Dictionary] = []

func _add_item(item: Dictionary) -> void:
	items.append(item)
func _remove_item(item) -> int:
	var i: int = 0
	for _item in items:
		if _item["slotInfo"] == items[i]["slotInfo"]:
			items.pop_at(i)
			break
		else:
			i += 1
			continue
	return i
func _clear_items() -> void:
	items.clear()
