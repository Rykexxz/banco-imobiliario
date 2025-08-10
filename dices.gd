extends Node

@onready var dice1 = $Dice
@onready var dice2 = $Dice2

func nice_roll() -> void:
	for dices in get_children():
		dices.roll()

func get_sum() -> int:
	return dice1.number + dice2.number
