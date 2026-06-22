extends Resource
class_name Backpack

var storage: Array = []
@export var storageSize: int

func _add_item(item: Dictionary) -> void:
	storage.append(item)
func _remove_item(index: int) -> void:
	storage.pop_at(index)
func _get_storage() -> Array:
	return storage
func _get_storageSize() -> int:
	return storageSize
