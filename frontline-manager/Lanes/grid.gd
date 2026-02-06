@tool
class_name grid
extends GridContainer

@export var width := 5:
	set(value):
		width = value
		_create_grid()
		_remove_grid()


@export var height := 5:
	set(value):
		height = value
		_create_grid()
		_remove_grid()


@export var cellWidth := 5:
	set(value):
		cellWidth = value
		_create_grid()
		_remove_grid()


@export var cellHeight := 5:
	set(value):
		cellHeight = value
		_create_grid()
		_remove_grid()
		


@export var seperation := 5:
	set(value):
		seperation = value
		_create_grid()
		_remove_grid()


const GRID_CELL = preload("res://Lanes/panel_container.tscn")

func _ready() -> void:
	_create_grid()
	Global.lane_width = width
	
	


func _create_grid():
	add_theme_constant_override("h_separation", seperation)
	add_theme_constant_override("v_separation", seperation)
	
	columns = width
	for i in width * height:
		var gridCellInst = GRID_CELL.instantiate()
		gridCellInst.custom_minimum_size = Vector2(cellWidth, cellHeight)
		add_child(gridCellInst.duplicate())
		

func _remove_grid():
	for node in get_children():
		node.queue_free()
