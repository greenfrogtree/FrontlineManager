extends Node2D
class_name LevelClass
@export var events: Array[event_resource]
@export var player: CharacterBody2D
@export var lane_manager: LaneManager
@export var lane_grid: GridContainer

var isValid = false
var object
var objectpos
var targetCell
var objectCells
var hover_update_timer = 0.0
var hover_update_interval = 0.016
var grid_size: Vector2
var tower_place_index = 0

var total_enemies_spawned := 0
var total_enemies_defeated := 0
var level_ended := false

@onready var level_end_modal: CanvasLayer = $LevelEndModal
func _ready() -> void:
	grid_size = Vector2(lane_grid.cellWidth, lane_grid.cellHeight)
	SignalBus.level_complete.connect(_on_level_complete)
	SignalBus.level_failed.connect(_on_level_failed)

func _on_level_complete():
	if level_ended: return
	level_ended = true
	level_end_modal.show_modal("Level Complete!")

func _on_level_failed():
	if level_ended: return
	level_ended = true
	level_end_modal.show_modal("Level Failed!")

func register_enemy_defeated():
	total_enemies_defeated += 1
	if total_enemies_defeated >= total_enemies_spawned and total_enemies_spawned > 0:
		SignalBus.level_complete.emit()

func _process(delta: float) -> void:
	hover_update_timer += delta
	if hover_update_timer >= hover_update_interval:
		hover_update_timer = 0.0
		_update_hover_effects()


func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Select") and not object:
		tower_placement()
	if Input.is_action_just_pressed("Select") and isValid:
		_place_placement(objectpos)
		if Global.towers_unplaced.size() <=0:
			start_waves()
	if object and Input.is_action_just_pressed("prev"):
		change_tower(-1)
	if object and Input.is_action_just_pressed("next"):
		change_tower(1)
	print(isValid)


func tower_placement():
	if len(Global.towers_unplaced) == 0: return
	tower_place_index = 0
	var newobj = load("res://tower_preview.tscn")
	var instobj = newobj.instantiate()
	instobj.update_tower(Global.towers_unplaced[tower_place_index])
	add_child(instobj)
	instobj.global_position = get_global_mouse_position()
	object = instobj

func change_tower(change):
	tower_place_index = (tower_place_index + change) % len(Global.towers_unplaced)
	object.update_tower(Global.towers_unplaced[tower_place_index])

func _get_target_cell(targetPos):
	for child:Control in lane_grid.get_children():
		if child.get_global_rect().has_point(targetPos):
			return child

func _reset_highlight():
	for child:Control in lane_grid.get_children():
		child.change_color(Color(0.5, 0.5, 0.5, 0.5))
		

func _get_object_cells() -> Array:
	var cells = []
	
	for child:Control in lane_grid.get_children():
		if child.get_global_rect().intersects(object.get_global_rect()):
			cells.append(child)
			
	return cells

func _check_and_highlight_cells():
	isValid = true
	
	var objectCellCount = (object.rect.size.x/grid_size.x) * (object.rect.size.y/grid_size.y)
	if objectCellCount != objectCells.size():
		isValid = false
	for cell in objectCells:
		if cell.full:
			isValid = false
			cell.change_color(Color.CRIMSON)
		else:
			cell.change_color(Color.GREEN)
			print(isValid)
	return isValid

func _place_placement(objectposreal):
	Global.towers_unplaced.erase(object.tower)
	
	object.set_on_place(objectposreal)
	object = null
	isValid = null


	for cell in objectCells:
		cell.full = true
	
	_reset_highlight()

	

func _update_hover_effects() -> void:
	if not object: return
	var mouse_position = get_global_mouse_position()
	var newTargetCell = _get_target_cell(mouse_position)
	
	if newTargetCell and newTargetCell != targetCell:
		targetCell = newTargetCell
		objectpos = targetCell.global_position + object.rect.size/2
		object.global_position = objectpos
		_reset_highlight()
		objectCells = _get_object_cells()
		isValid = _check_and_highlight_cells()

func start_waves():
	for event in events:
		await get_tree().create_timer(event.start_delay).timeout
		match event.event_type:
			Constants.EventTypes.WAVE:
				for enemy in event.wave.enemies:
					await get_tree().create_timer(enemy.start_delay).timeout
					var new_enemy = Loader.ENEMY_DICT[enemy.id].instantiate()
					new_enemy.spawn(enemy.lane, lane_manager)
					new_enemy.level = self
					add_child(new_enemy)
					total_enemies_spawned += 1
					await get_tree().create_timer(enemy.end_delay).timeout
				await get_tree().create_timer(event.wave.end_delay).timeout
		await get_tree().create_timer(event.end_delay).timeout
