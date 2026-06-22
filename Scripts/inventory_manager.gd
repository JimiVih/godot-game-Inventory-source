extends GridContainer

#--inventory_manager job--#
#The job of 'inventory manager' is to just show items that are for example in Players backpack_manager.gd 'items' Array
#Inventory manager points to the correct Index in 'items' Array
#Example: When inventory is open and user clicks one of the item icons, this manager sends signal to player_manager.gd
#and with the signal 'int' is delivered (that int is the items position in the 'items' array)
#player_manager.gd then does its own thing and calls functions in backpack_manager.gd
#--END--#

#dataPath is the path to either players inventory OR NPCs inventory (seller)
var slot: PackedScene = load("res://Scenes/slot.tscn")
signal item_removed(itemIndex: int)
var pickedSlot
@onready var player = $"../Player"
var player_data: Resource = preload("res://Resources/Inventory/player_inventory.tres")
var NPC_data: Resource
@export var isPlayer: bool = false
var isOpen: bool = false
var isUpdating: bool = false
var mousePressed: bool = false

func _ready() -> void:
	if isPlayer:
		player.connect("do_inventory", _on_do_inventory)
	else:
		return

func _openInventory(items: Array, size: int) -> void:
	columns = size / 3
	var itemAmount = items.size()
	var i: int = 0
	
	for s in size:
		var slot: Control = slot.instantiate()
		if i <= itemAmount - 1:
			slot.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			slot.connect("gui_input", _on_slot_gui_input)
			slot.connect("send_slot", _on_slot_send_slot)
			var slotItemIcon: Node2D = slot.get_child(0)
			slotItemIcon.texture = items[i]["icon"]
			var newDict: Dictionary = {"slotInfo": slot, "item": items[i]} 
			player_data._add_item(newDict)
			i += 1
			#print(player_data.items)
		self.add_child(slot)
func _closeInventory() -> void:
	#print(player_data.items)
	player_data._clear_items()
	var children = get_children()
	for c in children:
		if c.name != "border":
			if c.is_connected("gui_input", _on_slot_gui_input):
				c.disconnect("gui_input", _on_slot_gui_input)
			c.mouse_default_cursor_shape = Control.CURSOR_ARROW
			c.queue_free()
		else:
			continue
	
func _on_do_inventory(items: Array, size: int, update: bool) -> void:
	if !update and !isUpdating:
		#print("opening inventory")
		if !isOpen:
			isOpen = true
			_openInventory(items, size)
		else:
			isOpen = false
			_closeInventory()
	if update and isOpen:
		#print("updating")
		isUpdating = true
		_closeInventory()
		_openInventory(items, size)
		isUpdating = false

func _on_slot_send_slot(theSlot) -> void:
	pickedSlot = theSlot
func _on_slot_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if !event.pressed and event.ctrl_pressed:
			if pickedSlot != null:
				var i = player_data._remove_item(pickedSlot)
				item_removed.emit(i)
				pickedSlot = null
