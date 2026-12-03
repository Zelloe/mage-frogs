extends Node2D

@export var restart_delay := 1.5
@onready var ui = $HUD/UI
var round_over := false

func _ready():
	$Player1.died.connect(_on_player_died)
	$Player2.died.connect(_on_player_died)

func _on_player_died(player_id: int):
	# Só a primeira morte da rodada conta ponto
	if round_over:
		return
	round_over = true
	var winner := 2 if player_id == 1 else 1
	Score.add_point(winner)
	ui.show_round_winner(winner)
	await get_tree().create_timer(restart_delay).timeout
	get_tree().reload_current_scene()
