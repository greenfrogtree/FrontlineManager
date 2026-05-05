extends CharacterBody2D

@onready var area = $Area2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var area_2d: Area2D = $Area2D

@export_category("Stats")
@export var health: int
@export var stat_damage: int
@export var speed: int

var laneManager: LaneManager
var enemies = [
	preload("uid://da6rs6hxirkpy"),
	preload("uid://cxldkyceihred")
]
var lane = 0
var texture
var dead = false
var hit = false
func _ready() -> void:
	print("enemylane: " + str(lane))
		
func spawn(spawn_lane: int, lane_manager):
	laneManager = lane_manager
	lane = spawn_lane
	global_position = laneManager.get_lane_pos(lane)
	


#kill this
#	sprite.scale = Vector2(32./ texture.get_width(),32./ texture.get_height())

func switch_lane(idx: int):
	lane = idx
	position.y = laneManager.get_lane_pos(lane).y

func assign_lane(idx: int):
	lane = idx

func _physics_process(_delta: float) -> void:
	if dead == true: return
	velocity.x = -1 * speed
	velocity.y = 0
	if hit == false:
		sprite.play("walk")
	move_and_slide()
	
func damage(damage_info: AttackInfo):
	hit = true
	health -= damage_info.damage
	print("Damaged, new health:" + str(health) + "damage:" + str(damage_info.damage))
	if health <= 0 and sprite.animation != "death":
		dead = true
		area_2d.monitoring = false
		sprite.play("death")
		await sprite.animation_finished
		die()
	else:
		sprite.play("hit")
		await sprite.animation_finished
	hit = false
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
			attack.damage = stat_damage
			target.damage(attack)
