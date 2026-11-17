extends Node


signal player_died
signal player_alive
signal player_starving
signal player_thirsty
signal player_tired
signal player_rested
signal scene_changed


#Короче. Реализация проста. Здесь записывается текущее значение шкал, а сигнал scene_changer кричит, что сцена сменилась
#Потом перезаписывается значение под сохранённое
var current_hp
var current_hunger
var current_thirst
var current_sanity
var current_tiredness

func _process(delta: float) -> void:
	#print(current_hunger)
	pass
