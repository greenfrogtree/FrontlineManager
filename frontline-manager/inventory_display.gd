extends HBoxContainer
var inventory_slot = preload(Loader.PRELOAD_DICT.inventory_slot)
func _ready() -> void:
	SignalBus.inventory_changed.connect(_reload_inventory)

# Absolutely garbage implementation below, literally rebuilds whole inventory whenever something changes PROTOTYPE ONLY
func _reload_inventory() -> void:
	for i in get_children():
		i.queue_free()
	if Global.slot_based:
		#region Slot based inventory
		for slot in Global.slot_inventory:
			var new_slot = inventory_slot.instantiate()
			new_slot.setup(slot, 1)
			add_child(new_slot)
		#endregion
	else:
		#region Quantity based inventory
		for slot_id in Global.temp_inventory:
			var slot = Global.temp_inventory[slot_id]
			var new_slot = inventory_slot.instantiate()
			new_slot.setup(slot.item, slot.value)
			add_child(new_slot)
		#endregion
