extends Control

@onready var tower_container = $UI/scrol/towers
@onready var start_button = $Start
@onready var stat_pic = $UI/StatDisplay/StatPic
@onready var stat_hp = $UI/StatDisplay/HP
@onready var stat_dmg = $UI/StatDisplay/DMG
@onready var stat_cd = $UI/StatDisplay/CD
@onready var stat_rng = $UI/StatDisplay/RNG
@onready var stat_sta = $UI/StatDisplay/STA

var tower_button = preload("uid://dri620k7wqbmn")

func _ready():
	if len(Global.towers_owned) == 0: spawn_initial_towers()
	setup_tower_buttons()

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://c2d5ajn2f78bg")
	Global.towers_unplaced = Global.towers_selected

func spawn_initial_towers():
	for i in range(3):
		add_new_tower(Constants.Towers.BOXING)
	for i in range(3):
		add_new_tower(Constants.Towers.FOOTBALL)
	for i in range(3):
		add_new_tower(Constants.Towers.TENNIS)
	Global.towers_owned.shuffle()

func setup_tower_buttons():
	for tower in Global.towers_owned:
		add_tower_button(tower)

func add_new_tower(tower_const):
	var new_tower = Loader.TOWERS_DICT[tower_const].instantiate()
	new_tower.init_stats(Loader.TOWER_STATS[tower_const], Vector2(0.7, 0.15))
	Global.towers_owned.append(new_tower)

func add_tower_button(tower):
	var container = tower_container.get_child(tower_container.get_child_count() - 1)
	if container.get_child_count() >= 3:
		container = HBoxContainer.new()
		tower_container.add_child(container)
	var new_button = tower_button.instantiate()
	new_button.setup(tower)
	container.add_child(new_button)

func update_select(tower):
	if tower in Global.towers_selected:
		Global.towers_selected.erase(tower)
	else:
		Global.towers_selected.append(tower)
	start_button.disabled = len(Global.towers_selected) != 5

func display_stats(tower):
	var stats = tower.stats
	stat_pic.texture = stats.base_image
	stat_hp.text = "HP " + format_stat(stats.max_health)
	stat_dmg.text = "DMG " + format_stat(stats.base_damage)
	stat_cd.text = "CD " + format_stat(stats.cooldown_length)
	stat_rng.text = "RNG " + format_stat(stats.base_range)
	stat_sta.text = "STA " + format_stat(stats.stamina_per_attack) 

func format_stat(stat):
	var sigmastring = str(stat)
	var pot = sigmastring[0] + sigmastring[1] + sigmastring[2]
	if pot.contains("."): pot += sigmastring[3]
	return pot
