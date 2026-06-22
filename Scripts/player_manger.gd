extends CharacterBody2D
signal do_inventory(item_data: Array, size: int, updateInv: bool)
signal add_to_storage(item_data: Array)

var stats: Resource = preload("res://Resources/Character/player/playerStats.tres")
var backpack: Resource = preload("res://Resources/Backpack/backpacks/base_backpack.tres")
var move_direction: Vector2
@onready var inventory: GridContainer = $"../Inventory"
@onready var playerActions: Node = $PlayerMechanics/PlayerActions
@onready var _area2D: Area2D = $Area2D

#---Arrays for interactable areas and their bools---#
var npcs: Array = []
var items: Array[Area2D] = []
var worldInteractables: Array = []
var isNPC: bool = false

func _ready() -> void:
	inventory.connect("item_removed", _on_inventory_item_removed)
	playerActions.connect("interact_pressed", _on_interact_pressed)
	playerActions.connect("inventory_pressed", _on_inventory_pressed)
	_area2D.connect("area_entered", _on_area_entered)
	_area2D.connect("area_exited", _on_area_exited)

func _physics_process(delta: float) -> void:
	move_direction.x = (Input.get_axis("moveLeft", "moveRight") * stats.speed) # * speed
	move_direction.y = (Input.get_axis("moveUp", "moveDown") * stats.speed) # * speed
	velocity = move_direction

	move_and_slide()
#---Area2d detections---#
func _on_area_entered(area: Area2D) -> void:
	var areaGroup = area.get_groups()
	if areaGroup[0] == "groupItem":
		items.append(area)
		#print("items array: ", items)
		#print("this area belongs to 'groupItem'")
	
func _on_area_exited(area: Area2D) -> void:
	var areaGroup = area.get_groups()
	if areaGroup[0] == "groupItem":
		var i: int = 0
		for x in items:
			if x == area:
				#print("item: ", items.pop_at(i), " exited player area")
				items.pop_at(i)
			else:
				i += 1
				continue
				
#---PlayerActions---#
func _on_interact_pressed() -> void:
	if isNPC:
		pass
	if !isNPC:
		if items.size() > 0:
			var itemInstance: Area2D = items.front()
			if itemInstance == null:
				print("itemInstance is NULL")
				return
			else:
				#print(itemInstance.data)
				var data = {"icon": itemInstance.data.icon}
				backpack._add_item(data)
				items.pop_front().queue_free()
				do_inventory.emit(backpack._get_storage(), backpack._get_storageSize(), true)
				print(backpack._get_storage())

func _on_inventory_pressed() -> void:
	#print("Hello World")
	do_inventory.emit(backpack._get_storage(), backpack._get_storageSize(), false)
	print(backpack._get_storage())

#---Inventory---#
func _on_inventory_item_removed(itemIndex: int) -> void:
	backpack._remove_item(itemIndex)
	do_inventory.emit(backpack._get_storage(), backpack._get_storageSize(), true)
	print(backpack._get_storage())
