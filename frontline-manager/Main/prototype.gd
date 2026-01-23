extends Node2D

@export var lanemang: LaneManager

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
