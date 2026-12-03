extends Node

signal changed

var player_1 := 0
var player_2 := 0

func add_point(player: int):
	if player == 1:
		player_1 += 1
	else:
		player_2 += 1
	changed.emit()

func reset():
	player_1 = 0
	player_2 = 0
	changed.emit()
