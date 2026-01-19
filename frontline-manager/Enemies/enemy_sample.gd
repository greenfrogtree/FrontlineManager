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

func _ready() -> void:
	if manual_resource != null:
		load_enemy(manual_resource)
		lane = floor(global_position.y/Global.lane_width)
		
func spawn():
	add_to_group("enemy")
	laneManager = get_node("../LaneManager")
	lane = randi_range(0, laneManager.number_of_lanes - 1)
	global_position = laneManager.get_lane_pos(lane)
	load_enemy(enemies[randi_range(0, 0)])
	

func load_enemy(enemy: enemy_resource):
	texture = enemy.texture
	health = enemy.health
	base_damage = enemy.damage
	speed = enemy.speed
	sprite.texture = texture
	sprite.scale = Vector2(32./ texture.get_width(),32./ texture.get_height())

func switch_lane(idx: int):
	lane = idx
	position.y = laneManager.get_lane_pos(lane).y

func assign_lane(idx: int):
	lane = idx

func _physics_process(_delta: float) -> void:
	velocity.x = -1 * speed
	move_and_slide()
	
func damage(damage_info: AttackInfo):
	print("Damaged, new health:" + str(health) + "damage:" + str(damage_info.damage))
	health -= damage_info.damage
	if health <= 0:
		die()
		
func die():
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
			
		
