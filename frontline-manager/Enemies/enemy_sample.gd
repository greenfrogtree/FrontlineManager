extends CharacterBody2D

@onready var sprite = $Sprite2D
@onready var area = $Area2D
@export var manual_resource: enemy_resource
var laneManager: LaneManager
var enemies = [
	preload("uid://da6rs6hxirkpy"),
	preload("uid://cxldkyceihred")
]
var lane = 0
var texture
var health
var base_damage
var speed
var level: LevelClass
var _has_reached_end = false

func _ready() -> void:
	if manual_resource != null:
		load_enemy(manual_resource)
	print("enemylane: " + str(lane))
		
func spawn(spawn_lane: int, lane_manager):
	laneManager = lane_manager
	lane = spawn_lane
	global_position = laneManager.get_lane_pos(lane)
	

func load_enemy(enemy: enemy_resource):
	texture = enemy.texture
	health = enemy.health
	base_damage = enemy.damage
	speed = enemy.speed
	sprite.texture = texture
	sprite.scale = Vector2(32./ texture.get_width(),32./ texture.get_height())
	print("Enemy loaded: speed=" + str(speed) + " health=" + str(health))

func switch_lane(idx: int):
	lane = idx
	position.y = laneManager.get_lane_pos(lane).y

func assign_lane(idx: int):
	lane = idx

func _physics_process(_delta: float) -> void:
	velocity.x = -1 * speed
	velocity.y = 0
	move_and_slide()

	if global_position.x < 0 and not _has_reached_end:
		_has_reached_end = true
		print("Enemy reached end of screen, level failed. x=", global_position.x)
		if level and level.has_method("register_enemy_defeated"):
			level.register_enemy_defeated()
		print("Emitting level_failed signal from enemy")
		SignalBus.level_failed.emit()
		print("Signal emitted, about to queue_free")
		queue_free()
	
func damage(damage_info: AttackInfo):
	health -= damage_info.damage
	print("Damaged, new health:" + str(health) + "damage:" + str(damage_info.damage))
	if health <= 0:
		die()
		
func die():
	if level and level.has_method("register_enemy_defeated"):
		level.register_enemy_defeated()
	queue_free()

#func _on_area_2d_area_entered(area: Area2D) -> void:
	#if area.
	#print(area)


func _on_timer_timeout() -> void:
	for target in area.get_overlapping_bodies():
		print(target.name)
		if target.has_method("damage") and !target.is_in_group("enemy") and target.lane == lane:
			print("aura", target.name)
			var attack = AttackInfo.new()
			attack.damage = base_damage
			target.damage(attack)
			
		
