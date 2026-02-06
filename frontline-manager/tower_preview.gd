extends Sprite2D
@export var rect: Rect2
var tower

func update_tower(new_tower):
	tower = new_tower
	texture = tower.stats.base_image

func get_global_rect():
	return Rect2(global_position - rect.size/2, rect.size)

func set_on_place(objectpos):
	#replace with something later ^^^
	get_tree().current_scene.add_child(tower)
	tower.position = Vector2(objectpos.x, objectpos.y + 15)
	tower.lane = floor(objectpos.y) / 50
	print("lane " + str(tower.lane))
	modulate.a = 0.0
