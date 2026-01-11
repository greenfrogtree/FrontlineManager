extends Node2D
var pickup_object


@export var object_name: String
@export var value: int = 1
@export var id: int
@export var speed: float
@export var bounce_distance: float = 1
@export var sprite:Sprite2D
@export var inventory_manager: InventoryManager
@export var collision: CollisionShape2D
var picked_up: bool = false
var follow_rate: float = 0
@export var max_speed: float = 200
var rng = RandomNumberGenerator.new()
@export var item_info: item_resource
var in_pickup_range:= false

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
		global_position += (pickup_object.inner_pickup.global_position-global_position).normalized()*follow_rate*delta
		if taken and swung_out:
			die()

func pick_up(object):
		picked_up = true
		collision.disabled = true
		pickup_object=object
		var movement_tween1 = get_tree().create_tween()
		var bounce_point = global_position -(pickup_object.global_position - self.global_position).normalized()*bounce_distance
		movement_tween1.tween_property(self, "global_position", bounce_point, 0.15).set_ease(Tween.EASE_OUT)
		movement_tween1.tween_property(self, "follow_rate", max_speed, 0.3*rng.randf_range(0.8,1.2)).set_trans(Tween.TRANS_QUART)#.set_ease(Tween.EASE_IN_OUT)
		await get_tree().create_timer(0.2).timeout
		collision.disabled = false
		swung_out = true
func mouse_focus_gained(object):
	pass
	#Higlihgt or something
func mouse_focus_lost():
	pass
	#unhighlihgt or something		
func click(player):
	if in_pickup_range:
		pick_up(player)
func die():
	#pipe info back to main
	inventory_manager.item_gained(item_info, value)
	SignalBus.inventory_changed.emit()
	print("died" + str(swung_out))
	#cool stuff
	queue_free()


		
	pass # Replace with function body.




func _on_area_2d_mouse_entered() -> void:
	Global.player.switch_mouse_focus(self)
	pass # Replace with function body.


func _on_area_2d_mouse_exited() -> void:
	if Global.player.cur_focus_object == self:
		Global.player.cur_focus_object = null
		mouse_focus_lost()
	pass # Replace with function body.
