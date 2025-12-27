extends Control

#Node References
@export var sprite:TextureRect
@export var quantity_label: RichTextLabel
@export var description_box: TextureRect
@export var item_name_label: RichTextLabel
@export var item_description_label: RichTextLabel

func _ready() -> void:
	if Global.slot_based:
		quantity_label.visible = false
func _on_mouse_entered() -> void:
	pass # Replace with function body.
	description_box.visible = true


func _on_mouse_exited() -> void:
	description_box.visible = false
	pass # Replace with function body.

func setup(item: item_resource, quantity: int):
	pass
	quantity_label.text = str(quantity)
	sprite.texture = item.sprite
	item_name_label.text= item.name
	item_description_label.text = item.description
	
