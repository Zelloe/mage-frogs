extends Control

# Usados quando o poder ainda não tem ícone próprio em power_icons
const POWER_SPRITES := {
	"fire": preload("res://assets/icons/fire.png"),
	"water": preload("res://assets/icons/water.png"),
	"earth": preload("res://assets/icons/earth.png"),
	"wind": preload("res://assets/icons/air.png"),
	"lightning": preload("res://assets/icons/lightning.png"),
}

@export var power_manager: PowerManager
@export var power_icons: PowerIcons = preload("res://scenes/ui/power_icons.tres")
@export var icon_size := 64.0
@export var waiting_alpha := 0.4
@onready var player_1_powers = $Player1Powers
@onready var player_2_powers = $Player2Powers
@onready var score_label = $ScoreLabel
@onready var round_label = $RoundLabel

func _ready():
	power_manager.powers_changed.connect(update_powers)
	Score.changed.connect(update_score)
	update_powers()
	update_score()

func update_score():
	score_label.text = "%d x %d" % [Score.player_1, Score.player_2]

func show_round_winner(player: int):
	var player_name := "Godfrey" if player == 1 else "Epstheus"
	round_label.text = "%s marcou!" % player_name
	round_label.visible = true
	round_label.scale = Vector2(0.5, 0.5)
	var tween := create_tween()
	tween.tween_property(round_label, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func update_powers():
	fill_powers(player_1_powers, power_manager.player_1_powers, false)
	fill_powers(player_2_powers, power_manager.player_2_powers, true)

# O próximo poder a sair fica aceso e do lado de fora da tela; os outros ficam apagados
func fill_powers(container: HBoxContainer, powers: Array[String], next_on_right: bool):
	for child in container.get_children():
		container.remove_child(child)
		child.queue_free()
	for i in powers.size():
		var icon := TextureRect.new()
		icon.texture = get_power_icon(powers[i])
		icon.custom_minimum_size = Vector2(icon_size, icon_size)
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		if i > 0:
			icon.modulate.a = waiting_alpha
		container.add_child(icon)
		if next_on_right:
			container.move_child(icon, 0)

func get_power_icon(power: String) -> Texture2D:
	var icon: Texture2D = power_icons.get(power) if power_icons else null
	if icon:
		return icon
	var texture := AtlasTexture.new()
	texture.atlas = POWER_SPRITES[power]
	texture.region = Rect2(0, 0, 32, 32)
	return texture
