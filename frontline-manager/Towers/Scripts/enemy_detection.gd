extends Area2D
var enemy_count := 0
signal enemy_detected
var lane: int
func _on_body_entered(body: Node2D) -> void:
	print("bodby")
	if body.is_in_group("enemy") and body.lane == lane:
		print("ayo")
		enemy_count += 1
		if enemy_count ==1:
			enemy_detected.emit()



func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("enemy") and body.lane == lane:
		enemy_count -= 1
