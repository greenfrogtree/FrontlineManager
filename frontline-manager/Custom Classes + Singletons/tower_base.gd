extends StaticBody2D
class_name TowerBase

@export var max_health: int
@export var max_stamina: int
@export var cooldown_length: int
@export var stamina_per_attack: int
@export var damage_dropoff: Curve
@export var cooldown_dropoff: Curve
@export var tower_type: Constants.Towers

#Node references
@export var health_bar: ProgressBar
@export var stamina_bar: ProgressBar
@export var sprite: AnimatedSprite2D
@export var cooldown_timer: Timer
@export var enemy_detection: Node2D
@export var attack_component: Node2D

#@export var hurt_box: Area2D Currently unecessary? Not sure, we'll see if we need separate hurtbox besides base StaticBody
#Add something here for animations
var health: int:
	set(new_value):
		health = max(0, new_value)
		health_bar.value = health
var stamina: int:
	set(new_value):
		stamina = max(0, new_value)
		stamina_bar.value = stamina

var cooldown_done := false
func _ready():
	health = max_health
	stamina = max_stamina
	health_bar.max_value = max_health
	health_bar.value = health
	cooldown_timer.wait_time = cooldown_length
	cooldown_timer.start()
	enemy_detection.enemy_detected.connect(enemy_detected)
	sprite.animation_finished.connect(_on_animated_sprite_2d_animation_finished)
	cooldown_timer.timeout.connect(_on_cooldown_timeout)
	
func damage(damage_info: AttackInfo):
	health -= damage_info.damage
	health_bar.value = health
	if health <= 0:
		die()
		
func die():
	queue_free()
	#Placeholder, surely there's a better thing to do when they die
func enemy_detected():
	if cooldown_done:
		attack()

func attack():
	cooldown_done = false
	var attack_info = TowerAttackInfo.new()
	attack_info.damage_multiplier = damage_dropoff.sample(min(float(stamina)/float(max_stamina),1.0))
	attack_info.stamina_percent = min(float(stamina)/float(max_stamina),1.0)
	attack_component.attack(attack_info)
	sprite.play("attack")
	cooldown_timer.wait_time = cooldown_dropoff.sample(min(float(stamina)/float(max_stamina),1))
	cooldown_timer.start()
	await attack_component.attack_complete
	stamina -= stamina_per_attack


func _on_cooldown_timeout() -> void:
	if enemy_detection.enemy_count >= 1:
		attack()
	else:
		cooldown_done = true
	pass # Replace with function body.


func _on_animated_sprite_2d_animation_finished() -> void:
	if sprite.animation == "attack":
		sprite.play("idle")
	pass # Replace with function body.
