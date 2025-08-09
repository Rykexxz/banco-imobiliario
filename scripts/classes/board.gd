extends Object
class_name Board

const CASAS = 40
var house = 1
var players: Array[Player] = []

func x() -> void:
	for player in players:
		if player.local == 1:
			player.money += 2000
