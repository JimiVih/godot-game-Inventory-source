extends Node
signal interact_pressed
signal inventory_pressed

func _unhandled_key_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact"):
		#print("Interact KEY pressed")
		interact_pressed.emit()
			
	if Input.is_action_just_pressed("inventory"):
		#print("Inventory KEY pressed")
		inventory_pressed.emit()
