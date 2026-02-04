extends Node
var temp_inventory: Dictionary
var slot_inventory:= []
var towers_owned := []
var towers_selected := []
var towers_unplaced := []
var slot_based = true
var max_slots:= 5
var depth_leniency := 16
var player:Node2D
var lane_width = 40
