extends Area2D
var enemy_count := 0
signal enemy_detected

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		enemy_count += 1
		if enemy_count ==1:
			enemy_detected.emit()
	pass # Replace with function body.



func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		enemy_count -= 1
		if enemy_count ==1:
			enemy_detected.emit()
	pass # Replace with function body.
