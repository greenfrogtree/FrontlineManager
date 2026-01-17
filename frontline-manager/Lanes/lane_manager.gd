class_name LaneManager
extends Node2D

@export var number_of_lanes: int
@export var lane_start_y := 200
@export var lane_seperation := 80

var lanes: Array[Node2D]

func _ready() -> void:
	spawn_lanes()


func get_all_lanes(): return lanes

func get_lane_pos(idx: int) -> Vector2: 
	if idx > lanes.size():
		push_error("NOT A VALID LANE STUPID")
	return lanes[idx].position

func spawn_lanes():
	for lane_count in number_of_lanes:
		var lane = Node2D.new()
		lane.position.y = lane_start_y + lane_count * lane_seperation
		lane.position.x = self.global_position.x
		lane.name = "Lane " + str(lane_count)
		add_child(lane)
		lanes.append(lane)
