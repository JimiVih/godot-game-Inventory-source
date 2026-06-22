extends Control
signal send_slot(this)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			send_slot.emit(self)
