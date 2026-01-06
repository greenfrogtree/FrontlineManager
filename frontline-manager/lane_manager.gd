class_name LaneManager
extends Node2D

@export var number_of_lanes: int
@export var lane_start_y := 200
@export var lane_seperation := 80

var lane_positions: Array[Marker2D]

func _ready() -> void:
	spawn_lanes()


func get_all_lanes(): return lane_positions

func get_lane(idx: int): 
	if idx > lane_positions.size():
		return 0
	return lane_positions[idx] 

func spawn_lanes():
	for lane_count in number_of_lanes:
		var lane = Node2D.new()
		lane.position.y = lane_start_y + lane_count * lane_seperation
		lane.name = "Lane " + str(lane_count)
		add_child(lane)
