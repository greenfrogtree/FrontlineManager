extends Node2D

@export var lanemang: LaneManager


@onready var lane_grid: GridContainer = $LaneGrid


var isValid = false
var object
var objectpos
var targetCell
var objectCells
var hover_update_timer = 0.0
var hover_update_interval = 0.016
var grid_size: Vector2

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

func _ready() -> void:
	grid_size = Vector2(lane_grid.cellWidth, lane_grid.cellHeight)

func _process(delta: float) -> void:
	hover_update_timer += delta
	if hover_update_timer >= hover_update_interval:
		hover_update_timer = 0.0
		_update_hover_effects()


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Select") and not object:
		tower_placement(preload("res://icon.svg"))
	if Input.is_action_just_pressed("Select") and isValid:
		_place_placement(objectCells, objectpos)
	
	
	print(isValid)


func tower_placement(preview: Texture2D):
	var newobj = preload("res://tower_preview.tscn")
	var instobj = newobj.instantiate()
	instobj.texture = preview
	add_child(instobj)
	instobj.global_position = get_global_mouse_position()
	object = instobj
	

func _get_target_cell(targetPos):
	for child:Control in lane_grid.get_children():
		if child.get_global_rect().has_point(targetPos):
			return child

func _reset_highlight():
	for child:Control in lane_grid.get_children():
		child.change_color(Color(0.5, 0.5, 0.5, 0.5))
		

func _get_object_cells() -> Array:
	var cells = []
	
	for child:Control in lane_grid.get_children():
		if child.get_global_rect().intersects(object.get_global_rect()):
			cells.append(child)
			
	return cells

func _check_and_highlight_cells(objectCells: Array):
	var isValid = true
	var objectCellCount = (object.rect.size.x/grid_size.x) * (object.rect.size.y/grid_size.y)
	
	if objectCellCount != objectCells.size():
		isValid = false
	for cell in objectCells:
		if cell.full:
			isValid = false
			cell.change_color(Color.CRIMSON)
		else:
			cell.change_color(Color.GREEN)
			print(isValid)
	return isValid

func _place_placement(objectCells, objectposreal):
	object.set_on_place(objectposreal)
	object = null
	isValid = null


	for cell in objectCells:
		cell.full = true
	
	_reset_highlight()
	


func _update_hover_effects() -> void:
	if not object: return
	var mouse_position = get_global_mouse_position()
	var newTargetCell = _get_target_cell(mouse_position)
	
	if newTargetCell and newTargetCell != targetCell:
		targetCell = newTargetCell
		objectpos = targetCell.global_position + object.rect.size/2
		object.global_position = objectpos
		_reset_highlight()
		objectCells = _get_object_cells()
		isValid = _check_and_highlight_cells(objectCells)
