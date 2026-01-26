extends Area2D
var lane
@export var tower: TowerBase
func _ready() -> void:
	lane = tower.lane


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("projectile"):
		if body.lane == lane:
			body.die()
	pass # Replace with function body.
