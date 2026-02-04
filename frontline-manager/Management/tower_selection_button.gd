extends Button

var tower

func setup(t):
	tower = t
	icon = tower.stats.base_image
	
func _on_mouse_entered() -> void:
	get_tree().current_scene.display_stats(tower)

func _on_pressed() -> void:
	get_tree().current_scene.update_select(tower)
