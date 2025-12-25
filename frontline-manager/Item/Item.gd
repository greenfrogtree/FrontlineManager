extends Node2D
var pickup_object
@export var object_name: String
@export var value: int = 1
@export var id: int
@export var speed: float
@export var bounce_distance: float = 1
@export var sprite:Sprite2D
@export var inventory_manager: InventoryManager
var picked_up: bool = false
var follow_rate: float = 0
var max_speed: float = 200
var rng = RandomNumberGenerator.new()
var item_info: item_resource
var taken := false
var swung_out:= false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	sprite.texture = item_info.sprite
	swung_out = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if picked_up:
		global_position += (pickup_object.global_position-global_position).normalized()*follow_rate*delta
		if taken and swung_out:
			die()

func _on_area_2d_area_entered(area):
	if area.is_in_group("canPickUp") and !picked_up:
		print(swung_out)
		picked_up = true
		pickup_object=area.object_root
		var movement_tween1 = get_tree().create_tween()
		var bounce_point = global_position -(pickup_object.global_position - self.global_position).normalized()*bounce_distance
		movement_tween1.tween_property(self, "global_position", bounce_point, 0.15).set_ease(Tween.EASE_OUT)
		movement_tween1.tween_property(self, "follow_rate", max_speed, 0.3*rng.randf_range(0.8,1.2)).set_trans(Tween.TRANS_QUART)#.set_ease(Tween.EASE_IN_OUT)
		await get_tree().create_timer(0.2).timeout
		swung_out = true
		
		
		pass # Replace with function body.
func die():
	#pipe info back to main
	inventory_manager.item_gained(item_info, value)
	print("died" + str(swung_out))
	#cool stuff
	queue_free()
