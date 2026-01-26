extends RigidBody2D
class_name HorizontalProjectileBase
@export var hurt_box: Area2D
@export var miscellaneous_effects: Node2D = null
@export var sprite: Sprite2D
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var damage_argument
var lane: int
func _ready() -> void:
	hurt_box.body_entered.connect(_on_hurt_box_body_entered)


func _on_hurt_box_body_entered(body: Node2D) -> void:
	if !body.is_in_group("enemy"):
		return
	if body.lane == lane:
		if damage_argument: body.damage(damage_argument)
		die()

	pass # Replace with function body.
func die():
	queue_free()

func arc_launch(x_distance: float, y_max: float, target_velocity: float):
	gravity_scale = 1
	var start_velocity := Vector2(0,0)
	start_velocity.y = -sqrt(2 * gravity * y_max) #physics magic
	var time = (2*sqrt(2* y_max/gravity))
	x_distance += time * target_velocity
	start_velocity.x = (x_distance/time)
	linear_velocity = start_velocity
	
func arc_drop_launch(dx: float, dy: float, y_max: float, target_velocity: float):
	gravity_scale = 1
	var start_velocity := Vector2(0,0)
	start_velocity.y = -sqrt(2 * gravity * y_max) #physics magic
	var time = (sqrt(2 * gravity * y_max) + sqrt(2*gravity* (y_max - dy)))/gravity
	dx += time * target_velocity
	start_velocity.x = (dx/time)
	linear_velocity = start_velocity
func straight_launch(speed: float):
	gravity_scale = 0
	linear_velocity = Vector2(speed,0)
