extends Node
class_name Board

@onready var buttons: Panel = $Popup
@onready var playerName: Label = $BackGround/Label
@onready var playerMoney: Label = $BackGround/Label2
var players: Node
@onready var dices: Node = $Dices

func _init() -> void:
	players = Node.new()
	players.name = "Players"
	add_child(players)

func addPlayers(player: Player) -> void:
	players.add_child(player)
	playerset()

func playerset() -> void:
	for player in players.get_children():
		playerName.text = "Name: " + player.player
		playerMoney.text = "Money: $ " + str(player.money)
		player.name_changed.connect(func():
			playerName.text = "Name: " + player.player
		)
		player.money_changed.connect(func():
			playerMoney.text = "Money: $ " + str(player.money)
		)

func game() -> void:
	for player in players.get_children():
		await get_tree().create_timer(1).timeout
		dices.nice_roll()
		player.diceNumber = min(dices.get_sum(), 6)
		if player.local == 1:
			player.money += 2000
			print(player.player + "rebeu 2000")
		else:
			var house = Util.houses[player.local]
			print(house)
			if house is House:
				if house.owner == "None":
					print("Casa de Ninguém")
					if house.cost <= player.money:
						print("Quer comprar? " + str(house.cost))
						buttons.visible = true
						await buttons.pressed
						buttons.visible = false
						if buttons.pressed:
							player.money -= house.cost
							house.owner = player.player
							player.properties.append(house)
							print("Casa comprada")
						else:
							print("Ok casa não comprada")
				else:
					print("Casa de " + house.owner)
					var rent = house.get_rents()
					if player.money < rent:
						player.money = 0
						print(player.player + " faliu!")
					else:
						print("Aluguel = " + rent)
						player.money -= rent
						print(player.player + " - Dinheiro = " + str(player.money))
