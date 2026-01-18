extends Node2D



@export var lanemang: LaneManager
const test = preload("res://testplacementobj.tscn")
var gridsize: Vector2

func _ready() -> void:
	gridsize = Vector2(lanemang.cellWidth, lanemang.cellHeight)


func _on_timer_timeout() -> void:
	print("diddy")
	if lanemang.lanes.size() == 0:
		print("NO")
		return
	var enemyscene = preload("res://enemySample.tscn")
	var enemyinst = enemyscene.instantiate()
	var lane = randi_range(0, 4)
	enemyinst.assign_lane(lane)
	enemyinst.global_position = lanemang.get_lane_pos(lane)
	print(lanemang.get_lane_pos(lane))
	add_child(enemyinst)


#WHO THE FUCK WROTE THIS???? ^^^ - JECHT


func _on_grid_gui_input(event: InputEvent):
	pass
