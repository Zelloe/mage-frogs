
extends Node
class_name PowerManager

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


func draw_powers() -> Array[String]:
	var powers: Array[String] = []

	while powers.size() < POWERS_PER_PLAYER:
		var power = AVAILABLE_POWERS.pick_random()

		# Impede que o mesmo poder apareça 3 vezes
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

	# Verifica se o jogador realmente possui o poder
	if not inventory.has(power):
		return false

	# Remove apenas uma ocorrência
	inventory.erase(power)

	# Atualiza os estoques
	if player == 1:
		player_1_powers = inventory
		print(player_1_powers)
	else:
		player_2_powers = inventory
		print(player_2_powers)

	# Verifica se ambos ficaram sem poderes
	if player_1_powers.is_empty() and player_2_powers.is_empty():
		start_game()

	return true
