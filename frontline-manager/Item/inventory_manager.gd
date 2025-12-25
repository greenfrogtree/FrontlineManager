extends Node2D
class_name InventoryManager

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func item_gained(item: item_resource, amount: int):
	if Global.temp_inventory.get(item.id):
		Global.temp_inventory[item.id].value += amount
	else:
		#New Item (Popup here?)
		var new_item_slot: Dictionary = {"value": amount, "item": item}
		Global.temp_inventory[item.id] = new_item_slot
func item_lost(item: item_resource, amount: int) -> int:
	if Global.temp_inventory[item.id]:
		var lost = min(Global.temp_inventory[item.id].value, amount)
		Global.temp_inventory[item.id].value -= lost
		return lost
	else: return -1
