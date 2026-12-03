extends Node2D

const OBSTACLE_SCENES: Array[PackedScene] = [
	preload("res://scenes/maps/obstacles/amethyst.tscn"),
	preload("res://scenes/maps/obstacles/ruby.tscn"),
	preload("res://scenes/maps/obstacles/sapphire.tscn"),
	preload("res://scenes/maps/obstacles/chest.tscn"),
]

@export var restart_delay := 1.5
@onready var ui = $HUD/UI
var round_over := false

func _ready():
	$Player1.died.connect(_on_player_died)
	$Player2.died.connect(_on_player_died)
	spawn_obstacles()

func spawn_obstacles() -> void:
	var obstacle_count := randi_range(2, 4)
	for index in range(obstacle_count):
		var obstacle: Area2D = OBSTACLE_SCENES.pick_random().instantiate()
		obstacle.add_to_group("obstacles")
		obstacle.position = _get_obstacle_position()
		add_child(obstacle)

func _get_obstacle_position() -> Vector2:
	# Mantém os obstáculos dentro da arena e longe dos pontos iniciais dos jogadores.
	var position_candidate := Vector2.ZERO
	for attempt in range(20):
		position_candidate = Vector2(randf_range(-205.0, 205.0), randf_range(-82.0, 82.0))
		var far_from_players := (
			position_candidate.distance_to($Player1.position) >= 50.0
			and position_candidate.distance_to($Player2.position) >= 50.0
		)
		var far_from_obstacles := true
		for obstacle in get_tree().get_nodes_in_group("obstacles"):
			if position_candidate.distance_to(obstacle.position) < 36.0:
				far_from_obstacles = false
				break
		if far_from_players and far_from_obstacles:
			break
	return position_candidate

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
