extends ShapeCast2D
signal attack_complete
@export var attack_length: float
@export var base_damage: int
@export var base_knockback: int
@export var knockback_falloff: Curve
@export var knockback_direction: Vector2 = Vector2(1,0)
@export var tower_base: TowerBase
func attack(info: TowerAttackInfo):
	await get_tree().create_timer(attack_length).timeout
	enabled = true

	var damage_argument = AttackInfo.new()
	damage_argument.attack_direction = knockback_direction
	damage_argument.damage = base_damage * info.damage_multiplier
	damage_argument.knockback = base_knockback * knockback_falloff.sample(info.stamina_percent)
#	print(get_collider(0), get_collision_count(), is_colliding(), get_collider(0).lane)
	if get_collider(0) != null and get_collider(0).lane == info.lane and get_collider(0).has_method("damage"): 
		print("attacking")
		get_collider(0).damage(damage_argument)

	attack_complete.emit()
