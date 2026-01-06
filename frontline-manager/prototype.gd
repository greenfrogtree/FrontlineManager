extends Node2D

@export var lanemang: LaneManager

func _on_timer_timeout() -> void:
	print("diddy")
	
	if lanemang.lane_positions.size() == 0:
		print("NO")
		return
	var enemyscene = preload("res://enemySample.tscn")
	var enemyinst = enemyscene.instantiate()
	var lane = randi_range(0, 4)
	enemyinst.assign_lane(lane)
	enemyinst.global_position = lanemang.get_lane_pos(lane)
	print(lanemang.get_lane_pos(lane))
	add_child(enemyinst)
