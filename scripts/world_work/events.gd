extends Node


signal player_died
signal player_alive
signal player_starving
signal player_thirsty
signal player_tired
signal player_rested
signal scene_changed
signal player_won


#Короче. Реализация проста. Здесь записывается текущее значение шкал, а сигнал scene_changer кричит, что сцена сменилась
#Потом перезаписывается значение под сохранённое
var current_hp
var current_hunger
var current_thirst
var current_sanity
var current_tiredness

var current_time: float = 0

var can_move : bool
var can_use_ui : bool = true
var player_on_safe_zone : bool = true

var looking_on_lootable_object
var last_seen_lootable_object
var glob_grid_x: int = 1
var glob_grid_y: int = 1
var goods: Array = []

var saved_containers: Dictionary = {}
var initial_containers: Dictionary = {}

func _process(delta: float) -> void:
	pass
