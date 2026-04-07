extends CanvasLayer

@onready var modal_panel = $PanelContainer
@onready var message_label = $PanelContainer/VBoxContainer/MessageLabel
@onready var return_button = $PanelContainer/VBoxContainer/ReturnButton

var is_active = false

func _ready():
	visible = false
	return_button.pressed.connect(_on_return_pressed)

func show_modal(message: String):
	is_active = true
	message_label.text = message
	visible = true
	modal_panel.pivot_offset = modal_panel.size / 2

func _on_return_pressed():
	for tower in Global.towers_owned:
		if tower.is_inside_tree():
			tower.get_parent().remove_child(tower)
	for slot in Global.slot_inventory:
		if slot != null and slot is Node and slot.is_inside_tree():
			slot.get_parent().remove_child(slot)
	get_tree().change_scene_to_file("res://Management/management.tscn")
