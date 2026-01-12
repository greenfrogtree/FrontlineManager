extends RigidBody2D
class_name HorizontalProjectileBase
@export var speed: int
@export var damage: int
@export var knockback: int
@export var collision: CollisionShape2D
@export var hurt_box: Area2D
@export var miscellaneous_effects: Node2D = null
@export var sprite: Sprite2D
var depth_value: int
func _ready() -> void:
	gravity_scale = 0
	linear_velocity = Vector2(speed,0)
	collision.disabled = true
	hurt_box.body_entered.connect(_on_hurt_box_body_entered)


func _on_hurt_box_body_entered(body: Node2D) -> void:
	if !body.is_in_group("enemy"):
		return
	if abs(body.global_position.y - depth_value) <= Global.depth_leniency:
		var damage_argument = AttackInfo.new()
		damage_argument.damage = damage
		damage_argument.attack_direction = Vector2(1,0)
		damage_argument.knockback = knockback
		body.damage(damage_argument)

	pass # Replace with function body.
