extends CharacterBody2D

@export var speed := 30
var laneManager: LaneManager
var lane = 0

func _ready() -> void:
	laneManager = get_tree().get_first_node_in_group("lanemanager")

func switch_lane(idx: int):
	lane = idx
	position.y = laneManager.get_lane_pos(lane).y

func assign_lane(idx: int):
	lane = idx

func _physics_process(delta: float) -> void:
	velocity.x = -1 * speed
	move_and_slide()
	
