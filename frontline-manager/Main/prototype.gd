extends Node2D

@export var lanemang: LaneManager
var isValid = false
var object
var testobj = preload("res://Towers/boxer.tscn")
var targetCell
var objectCells
#var enemyscene = preload("uid://cjbqiowrhfg10")
#
#func _on_timer_timeout() -> void:
	#print("diddy")
	#if lanemang.lanes.size() == 0:
		#print("NO")
		#return
	#var enemyinst = enemyscene.instantiate()
	#add_child(enemyinst)
	#enemyinst.spawn()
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
	elif Input.is_action_just_pressed("Select") and isValid:
		_place_placement(objectCells)



func _on_grid_ui_input(event: InputEvent):
	if not object: return
	var mouse_position = get_global_mouse_position()
	var newTargetCell = _get_target_cell(mouse_position)
	
	if newTargetCell and newTargetCell != targetCell:
		targetCell = newTargetCell
		object.global_position = targetCell.global_position + object.rect.size/2
		
		_reset_highlight()
		objectCells = _get_object_cells()
		isValid = _check_and_highlight_cells(object)
		

func _get_target_cell(targetPos):
	for child:Control in lanemang.get_children():
		if child.get_global_rect().has_point(targetPos):
			return child

func _reset_highlight():
	for child:Control in lanemang.get_children():
		child.change_color(Color(0.5, 0.5, 0.5, 0.5))
		

func _get_object_cells() -> Array:
	var cells = []
	
	for child:Control in lanemang.get_children():
		if child.get_global_rect().intersects(object.get_global_rect()):
			cells.append(child)
			
	return cells

func _check_and_highlight_cells(objectCells: Array):
	var isValid = true
	var objectCellCount = (object.rect.size.x/lanemang.x) * (object.rect.size.y/lanemang.y)
	
	return isValid

func _place_placement(objectCells):
	object.set_on_place()
	object = null
	isValid = null
	
	for cell in objectCells:
		cell.full = true
	
	_reset_highlight()
	
