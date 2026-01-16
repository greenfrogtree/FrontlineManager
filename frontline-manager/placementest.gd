extends Sprite2D

const TILE_SIZE := Vector2(16, 16)
var scale_tween: Tween
var default_scale

func _ready() -> void:
	default_scale = scale


func _physics_process(delta: float) -> void:
	global_position = get_global_mouse_position().snapped(TILE_SIZE) + TILE_SIZE/2.0
	


func _place_thing():
	scale_tween = create_tween()
	scale_tween.tween_property(self, "scale", 1.0, 0.3).set_trans(Tween.TRANS_QUINT)
	modulate.a = 1
