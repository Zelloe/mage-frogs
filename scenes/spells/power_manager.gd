extends Node
class_name PowerManager

signal powers_updated(player: int, powers: Array[String])
signal powers_replenished

const AVAILABLE_POWERS: Array[String] = [
	"fire",
	"water",
	"earth",
	"lightning",
	"wind",
	"ice"
]

const POWERS_PER_PLAYER: int = 3

var player_1_powers: Array[String] = []
var player_2_powers: Array[String] = []


func start_game():
	player_1_powers = draw_powers()
	player_2_powers = draw_powers()

	powers_updated.emit(1, player_1_powers)
	powers_updated.emit(2, player_2_powers)


func draw_powers() -> Array[String]:
	var powers: Array[String] = []

	while powers.size() < POWERS_PER_PLAYER:
		var power = AVAILABLE_POWERS.pick_random()

		if powers.count(power) < 2:
			powers.append(power)

	return powers


func consume_power(player: int, power: String) -> bool:
	var inventory: Array[String]

	if player == 1:
		inventory = player_1_powers
	elif player == 2:
		inventory = player_2_powers
	else:
		return false

	if not inventory.has(power):
		return false

	inventory.erase(power)

	if player == 1:
		player_1_powers = inventory
	else:
		player_2_powers = inventory

	powers_updated.emit(player, inventory)

	if player_1_powers.is_empty() and player_2_powers.is_empty():
		start_game()
		powers_replenished.emit()

	return true
