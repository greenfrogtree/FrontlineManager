extends RayCast2D
signal attack_complete
@export var attack_distance: float
@export var max_height: float
@export var attack_time_to_hit: float
@export var attack_length: float
@export var base_damage: int
@export var base_knockback: int
@export var knockback_falloff: Curve
@export var knockback_direction: Vector2 = Vector2(1,0)
@export var tower_base: TowerBase
@export var projectile: PackedScene
@export var release_point: Node2D
@export var drop_distance: float = 0

func attack(info: TowerAttackInfo):
	await get_tree().create_timer(attack_length).timeout
	enabled = true

	var damage_argument = AttackInfo.new()
	damage_argument.attack_direction = knockback_direction
	damage_argument.damage = base_damage * info.damage_multiplier
	if knockback_falloff: damage_argument.knockback = base_knockback * knockback_falloff.sample(info.stamina_percent)
#	print(get_collider(0), get_collision_count(), is_colliding(), get_collider(0).lane)
	if get_collider() != null and get_collider().lane == info.lane and get_collider().has_method("damage") and get_collider().is_in_group("enemy"): 
		print("attacking")
		var new_projectile = projectile.instantiate()
		#print("daba", release_point != null, release_point.global_position)
		add_child(new_projectile)
		if release_point != null: new_projectile.global_position = release_point.global_position
		new_projectile.lane = info.lane
		new_projectile.damage_argument = damage_argument
		if drop_distance != 0: 
			new_projectile.arc_drop_launch(get_collider().global_position.x-global_position.x, drop_distance, max_height, get_collider().velocity.x)
		else: new_projectile.arc_launch(get_collider().global_position.x-global_position.x, max_height, get_collider().velocity.x)
#	else:
#		print("dama info: " + str(get_collider() != null) + str(get_collider().lane) + str(info.lane))

	attack_complete.emit()
