extends CharacterBody2D

# =========================
# CONFIG / TUNING VARIABLES
# =========================
@export var speed: float = 70.0
@export var accel: float = 600.0
@export var friction: float = 300.0
@export var squash_frequency: float = 0.2

# =========================
# STATE VARIABLES
# =========================
var input_dir: Vector2 = Vector2.ZERO
var squashing: bool = false
var lane: int
# ==========================
# PICKUP/GiVE VARIABLES
#===========================
@export var give_range: int
var pickup_queue: Array = []
var best_pickup_distance = 1000
var cur_focus_object = null
var cur_slot: int = 0

# =========================
# NODE REFERENCES
# =========================
@export var sprite: Sprite2D
@export var hitbox: CollisionShape2D
@export var inner_pickup: Area2D
# =========================
# GODOT CALLBACKS
# =========================
func _ready() -> void:
	set_collision_layer_value(1, true)
	Global.player = self
func _process(delta: float) -> void:
	# ========================Inputs==============================
	input_dir = get_movement_input()
	if Input.is_action_just_pressed("pick_up"):
		pick_up()			
	if Input.is_action_just_pressed("Select"):
		if cur_focus_object!= null: cur_focus_object.click(self)
	# Flip sprite based on horizontal movement
	if input_dir.x > 0:
		sprite.flip_h = false
	elif input_dir.x < 0:
		sprite.flip_h = true

	# Apply friction when no input
	if input_dir == Vector2.ZERO:
		if velocity.length() > friction * delta:
			velocity -= velocity.normalized() * friction * delta
		else:
			velocity = Vector2.ZERO
	else:
		# Accelerate toward movement direction
		velocity += input_dir * accel * delta
		velocity = velocity.limit_length(speed)

	# Squash & stretch animation trigger
	if velocity.length() > 0 and not squashing:
		stretch_and_squash()
	elif input_dir.length() == 0:
		reset_squash()

	move_and_slide()
	lane = floor(global_position.y/Global.lane_width)
# =========================
# INPUT
# =========================
func get_movement_input() -> Vector2:
	var dir := Vector2.ZERO
	dir.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	dir.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	return dir.normalized()

# =========================
# ANIMATION
# =========================
func stretch_and_squash() -> void:
	squashing = true

	var squash_tween = create_tween()
	
	squash_tween.tween_property(sprite, "scale", Vector2(0.9, 1.2), squash_frequency)
	
	await get_tree().create_timer(squash_frequency).timeout
	squash_tween = create_tween()
	squash_tween.tween_property(sprite,"scale", Vector2(1.2, 0.9), squash_frequency)

	await get_tree().create_timer(squash_frequency).timeout

	squashing = false
	squash_tween.kill()
func reset_squash() -> void:
	var squash_tween := create_tween()
	squash_tween.tween_property(sprite, "scale", Vector2.ONE, squash_frequency / 4)
	await get_tree().create_timer(squash_frequency/4).timeout
	squash_tween.kill()

# =================================
# PICKUP
# ================================

func pick_up():
	if pickup_queue.size() > 0:
		#Assume closest item is first in queue, then check with brute force iteration
		var best_item = pickup_queue[0]
		best_pickup_distance = (pickup_queue[0].global_position - self.global_position).length_squared()
		for item in pickup_queue:
			if abs(item.global_position - self.global_position).length_squared() < best_pickup_distance:
				best_item = item
				best_pickup_distance = abs(item.global_position - self.global_position)
		#Pickup best item, sending self on method cus it needs it
		best_item.pick_up(self)
		pickup_queue.erase(best_item)
		
func switch_mouse_focus(new_object):
	if cur_focus_object!= null: cur_focus_object.mouse_focus_lost()
	new_object.mouse_focus_gained()
	cur_focus_object = new_object
func _on_pickup_area_entered(area: Area2D) -> void: #I should really put this on a different collision layer for optimization
	#Check if area detected is item
	if !area.is_in_group("pickup"):
		return
	#Add to queue
	pickup_queue.append(area.object_root)
	area.object_root.in_pickup_range = true
	pass # Replace with function body.
func _on_pickup_area_exited(area: Area2D) -> void:
	pass # Replace with function body.
	if !area.is_in_group("pickup"):
		return
	pickup_queue.erase(area.object_root)
	area.object_root.in_pickup_range = false
func _on_inner_pickup_area_entered(area: Area2D) -> void:
	if area.is_in_group("pickup"):
		if area.object_root.picked_up:
			area.object_root.taken = true
	pass # Replace with function body.

func damage(attack):
	print(attack.damage)
