extends Sprite2D
@export var rect: Rect2

func get_global_rect():
	return Rect2(global_position - rect.size/2, rect.size)

func set_on_place(objectpos):
	var test = preload("res://Towers/boxer.tscn")
	var newtest = test.instantiate()
	#replace with something later ^^^
	get_tree().root.add_child(newtest)
	newtest.position = Vector2(objectpos.x, objectpos.y + 15)
	print("Okay")
	modulate.a = 0.0
