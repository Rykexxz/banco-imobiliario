extends Node
class_name Player

@export_range(2, 12) var diceNumber = 0
@export var player: String = "Player"
@export var money: int = 2500
@export_range(1, 40) var local

func _init() -> void:
	pass
