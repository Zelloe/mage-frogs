extends Control

const GAME_SCENE := "res://scenes/game/game.tscn"

@export var blink_speed := 1.5
@onready var press_label = $Content/PressLabel
var time := 0.0

func _process(delta: float) -> void:
	time += delta
	press_label.modulate.a = 0.6 + 0.4 * cos(time * blink_speed * TAU)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("p1_action") or event.is_action_pressed("p2_action"):
		Score.reset()
		get_tree().change_scene_to_file(GAME_SCENE)
