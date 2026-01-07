extends StaticBody2D
class_name TowerBase

@export var max_health: int
@export var max_stamina: int
@export var cooldown_length: int
@export var tower_type: Constants.Towers

#Node references
@export var health_bar: ProgressBar
@export var sprite: AnimatedSprite2D
@export var cooldown_timer: Timer
@export var enemy_detection: Node2D
@export var attack_component: Node2D
#@export var hurt_box: Area2D Currently unecessary? Not sure, we'll see if we need separate hurtbox besides base StaticBody
#Add something here for animations
var health: int
var stamina: int
var cooldown_done := false
func _ready():
	health = max_health
	stamina = max_stamina
	health_bar.max_value = max_health
	health_bar.value = health
	cooldown_timer.wait_time = cooldown_length
	cooldown_timer.start()
	enemy_detection.enemy_detected.connect(enemy_detected)
	
func damage(damage_info: AttackInfo):
	health -= damage_info.damage
	health_bar.value = health
	
func enemy_detected():
	if cooldown_done:
		attack()

func attack():
	cooldown_done = false
	#attack_component.attack()
	sprite.play("attack")
	cooldown_timer.start()


func _on_cooldown_timeout() -> void:
	if enemy_detection.enemy_count >= 1:
		attack()
	else:
		cooldown_done = true
	pass # Replace with function body.
