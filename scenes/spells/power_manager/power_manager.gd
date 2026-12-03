extends Node
class_name PowerManager

const AVAILABLE_POWERS: Array[String] = [
	"fire",
	"water",
	"earth",
	"wind",
	"lightning"
]

const POWERS_PER_PLAYER: int = 3

signal powers_changed

var player_1_powers: Array[String] = []
var player_2_powers: Array[String] = []


func _ready():
	start_game()


func start_game():
	player_1_powers = draw_powers()
	player_2_powers = draw_powers()
	powers_changed.emit()


func draw_powers() -> Array[String]:
	var powers: Array[String] = []

	while powers.size() < POWERS_PER_PLAYER:
		var power: String = AVAILABLE_POWERS.pick_random()

		# Vento aparece no máximo uma vez; os outros, no máximo duas
		var max_count := 1 if power == "wind" else 2
		if powers.count(power) < max_count:
			powers.append(power)

	return powers


func next_power(player: int) -> String:
	var inventory: Array[String] = player_1_powers if player == 1 else player_2_powers
	if inventory.is_empty():
		return ""
	return inventory[0]


func consume_power(player: int, power: String) -> bool:
	var inventory: Array[String] = player_1_powers if player == 1 else player_2_powers

	# Verifica se o jogador realmente possui o poder
	if not inventory.has(power):
		return false

	# Remove apenas uma ocorrência (o array é o mesmo do jogador, não uma cópia)
	inventory.erase(power)
	powers_changed.emit()

	# Verifica se ambos ficaram sem poderes
	if player_1_powers.is_empty() and player_2_powers.is_empty():
		start_game()

	return true
