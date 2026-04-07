extends StaticBody2D
class_name TowerBase

@export var max_health: int
@export var max_stamina: int
@export var cooldown_length: int
@export var stamina_per_attack: int
@export var damage_dropoff: Curve
@export var cooldown_dropoff: Curve
@export var tower_type: Constants.Towers

#placement area
@export var rectplacement: Rect2


@export var accepted_items: Array[Constants.Items] = [Constants.Items.HEALTH_UP, Constants.Items.STAMINA_UP, Constants.Items.REGEN]
@export var ammunition: ammunition_resource
#Node references
@export var health_bar: ProgressBar
@export var stamina_bar: ProgressBar
@export var ammo_bar: GridContainer
@export var sprite: AnimatedSprite2D
@export var collision: CollisionShape2D
@export var cooldown_timer: Timer
@export var enemy_detection: Node2D
@export var attack_component: Node2D
var ammo_icon := load("uid://dbxuovbjjxfnx")
var ammo_icons := []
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
var ammo: int:
	set(new_value):
		if new_value > ammo:
			for i in range(new_value - ammo):
				var new_icon = ammo_icon.instantiate()
				new_icon.texture = ammunition.ui_icon
				ammo_bar.add_child(new_icon)
				ammo_icons.append(new_icon)
		if new_value < ammo:
			for i in range(ammo - new_value):
				if i != null: ammo_icons.pop_back().queue_free()
		ammo = new_value		
			
	
var lane: int:
	set(new_value):
		if lane != null and lane != new_value:
			push_error("Lane Assignment in error with Position-based Lanes")
		lane = new_value
		enemy_detection.lane = new_value
var status_effects : Array = []
enum StatusEffects {
	REGEN
}
@export var regen_timer: Timer
@export var regen_tick_timer: Timer
var cooldown_done := true

var stats

func _ready():
	health = max_health
	stamina = max_stamina
	health_bar.max_value = max_health
	health_bar.value = health
	if ammunition: ammo = ammunition.starting_quanitity
	cooldown_timer.wait_time = cooldown_length
	cooldown_timer.start()
	enemy_detection.enemy_detected.connect(enemy_detected)
	#sprite.animation_finished.connect(_on_animated_sprite_2d_animation_finished)
	cooldown_timer.timeout.connect(_on_cooldown_timeout)
	regen_timer.timeout.connect(_on_regen_timeout)
	regen_tick_timer.timeout.connect(_on_regen_tick_timeout)
	self.mouse_entered.connect(_mouse_entered)
	self.mouse_exited.connect(_mouse_exited)
	# TESTIN
#	if ammunition: ammo = 100

func damage(damage_info: AttackInfo):
	sprite.play("hurt")
	health -= damage_info.damage
	health_bar.value = health
	if health <= 0:
		die()
		
func die():
	sprite.play("death")
	await sprite.animation_finished
	if is_inside_tree():
		get_parent().remove_child(self)
	#Placeholder, surely there's a better thing to do when they die
func enemy_detected():
	print("DETECTED")
	print(str(cooldown_length) + " b " + str(cooldown_timer.wait_time))
	if cooldown_done:
		attack()

func attack():
	if ammunition: print("ATTACKING")
	if ammunition != null: #Check if it uses ammunition
		if ammo <= 0: #Check if ammo
			return
		ammo -= 1
	if ammunition: print("STILL ATTACKING")
	cooldown_done = false
	var attack_info = TowerAttackInfo.new()
	attack_info.damage_multiplier = damage_dropoff.sample(min(float(stamina)/float(max_stamina),1.0))
	attack_info.stamina_percent = min(float(stamina)/float(max_stamina),1.0)
	attack_info.lane = lane
	attack_component.attack(attack_info)
	sprite.play("attack")
	cooldown_timer.wait_time = cooldown_dropoff.sample(min(float(stamina)/float(max_stamina),1))
	cooldown_timer.start()
	await attack_component.attack_complete
	stamina -= stamina_per_attack


func _on_cooldown_timeout() -> void:
	print("COOLDOWN DONE")
	if enemy_detection.enemy_count >= 1:
		attack()
	else:
		cooldown_done = true

func _on_regen_timeout() ->void:
	if StatusEffects.REGEN in status_effects:
		status_effects.erase(StatusEffects.REGEN)
func _on_regen_tick_timeout() -> void:
	if StatusEffects.REGEN in status_effects:
		health += 4
		regen_tick_timer.start()

func _on_animated_sprite_2d_animation_finished() -> void:
	if sprite.animation == "attack" or sprite.animation == "hurt":
		if stamina >=50: sprite.play("idle")
		else: sprite.play ("tired_idle")
	pass # Replace with function body.


func _mouse_entered() -> void:
	Global.player.switch_mouse_focus(self)
	pass # Replace with function body.


func _mouse_exited() -> void:
	if Global.player.cur_focus_object == self:
		Global.player.cur_focus_object = null
		
func mouse_focus_gained():
	pass
	#Higlihgt or something
func mouse_focus_lost():
	pass
	#unhighlihgt or something
func click(player):
	if (player.global_position - self.global_position).length() > player.give_range:
		return
	if Global.slot_inventory.size() < 1: return
	var item_id = Global.slot_inventory[player.cur_slot].id
	if !item_id in accepted_items: #Check if item is accepted
		return
	Global.slot_inventory.pop_at(player.cur_slot)
	SignalBus.inventory_changed.emit()
	if player.cur_slot > Global.slot_inventory.size():
		player.cur_slot = Global.slot_inventory.size()-1
	if ammunition and item_id == ammunition.id:
		ammo += 1
	match item_id:
		Constants.Items.HEALTH_UP:
			health += 30
		Constants.Items.STAMINA_UP:
			stamina += 30
		Constants.Items.REGEN:
			status_effects.append(StatusEffects.REGEN)
			regen_tick_timer.start()
			regen_timer.start()



#placement code

func _get_global_rect():
	return Rect2(global_position - rectplacement.size / 2, rectplacement.size)

func set_on_place():
	modulate.a = 1.0


func init_stats(base_stats, adj = Vector2(1, 0)):
	stats = base_stats.duplicate()
	stats.max_health *= randomize_stat(adj)
	stats.cooldown_length /= randomize_stat(adj)
	stats.stamina_per_attack /= randomize_stat(adj)
	stats.base_damage *= randomize_stat(adj)
	stats.base_range *= randomize_stat(adj)
	set_stats()
	
func set_stats():
	max_health = stats.max_health
	cooldown_length = stats.cooldown_length
	stamina_per_attack = stats.stamina_per_attack
	attack_component.base_damage = stats.base_damage
	enemy_detection.get_child(0).shape.size.x = stats.base_range

func randomize_stat(adj):
	return randf_range(adj.x - adj.y, adj.x + adj.y)
	
