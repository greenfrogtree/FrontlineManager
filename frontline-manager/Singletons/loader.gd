extends Node
const PRELOAD_DICT = {
	"inventory_slot" : "uid://6sxqfd0xbykn"
	
}

var ENEMY_DICT = {
	Constants.Enemies.GODOT_FACE : load("uid://bhqbrofu1bcmi"),
	Constants.Enemies.ALIEN: load("uid://c220bq6h26ccd")
}

var TOWERS_DICT = {
	Constants.Towers.BOXING: load("uid://d010xgexs212m"),
	Constants.Towers.FOOTBALL: load("uid://b4hixv38ljsa5"),
	Constants.Towers.TENNIS: load("uid://cpgm74r7vh1wb")
}

var TOWER_STATS = {
	Constants.Towers.BOXING: preload("uid://cmhyju0g8medp"),
	Constants.Towers.FOOTBALL: preload("uid://4lhqqnn5u6a3"),
	Constants.Towers.TENNIS: preload("uid://cblpq4cgb0hti")
}
