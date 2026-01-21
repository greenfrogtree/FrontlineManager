extends Node2D

@export var lanemang: LaneManager

var enemyscene = preload("res://Enemies/enemySample.tscn")

var object
var testobj = preload("res://Towers/boxer.tscn")
func _on_timer_timeout() -> void:
	print("diddy")
	if lanemang.lanes.size() == 0:
		print("NO")
		return
	var enemyinst = enemyscene.instantiate()
	add_child(enemyinst)
	enemyinst.spawn()
	#var lane = randi_range(0, lanemang.number_of_lanes - 1)
	#enemyinst.assign_lane(lane)
	#enemyinst.global_position = lanemang.get_lane_pos(lane)
	#print(lanemang.get_lane_pos(lane))
	


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Select") and not object:
		var newPlacement = testobj.instantiate()
		add_child(newPlacement)
		newPlacement.global_position = get_global_mouse_position()
		object = newPlacement
		



func _on_grid_ui_input(event: InputEvent):
	if not object: return
	var mouse_position = get_global_mouse_position()
	var newTargetCell = _get_target_cell(mouse_position)

func _get_target_cell(targetPos):
	for child:Control in lanemang.get_children():
		if child.get_global_rect().has_point(targetPos):
			return child
