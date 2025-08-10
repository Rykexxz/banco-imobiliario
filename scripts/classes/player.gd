extends Node
class_name Player

signal name_changed
signal money_changed

@export_range(2, 12) var diceNumber = 0:
	set(v):
		diceNumber = v
		if local + diceNumber > 40:
			local = abs(40 - local - diceNumber)
		else:
			local += diceNumber
@export var player: String = "Player":
	set(v):
		player = v
		name = player
		name_changed.emit()
@export var money: int = 10000:
	set(v):
		money = v
		money_changed.emit()
@export_range(1, 40) var local: int = 1
var properties = []

func _init() -> void:
	name = player
