extends Node2D
class_name InventoryManager
#Manager script that can be attached to scenes, adds and subtracts from inventory stored in the Global script
#Two prototyped systems in here: One "Quantity" is for an inventory where items are stored as quantities by type of item, as in |Water x 3, Apple x2|
# "Slot" is where the inventory is composed of slots that hold singular items, possibly of the same type, as in |Water, Water, Water, Apple, Apple|
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func item_gained(item: item_resource, amount: int):
	if Global.slot_based:
		#region Slot based inventory system
		if Global.slot_inventory.size() < Global.max_slots:
			Global.slot_inventory.append(item)
		#endregion
	
	else:
		#region Quantity based inventory systenm
		if Global.temp_inventory.get(item.id):
			pass
			Global.temp_inventory[item.id].value += amount
		else:
			#New Item (Popup here?)
			var new_item_slot: Dictionary = {"value": amount, "item": item}
			Global.temp_inventory[item.id] = new_item_slot
	print(Global.temp_inventory)
	print(Global.slot_inventory)
#endregion
	
func item_lost(item: item_resource, amount: int) -> int: #Returns number of items lost, or -1 if there were none left
	#region Quantity based inventory systenm
	if Global.temp_inventory[item.id]:
		var lost = min(Global.temp_inventory[item.id].value, amount)
		Global.temp_inventory[item.id].value -= lost
		return lost
	else: return -1
	#endregion
	
