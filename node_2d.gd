extends Node2D

func _ready() -> void:
	var board = $Board
	var p = Player.new()
	p.player = "Rykexxz"
	board.addPlayers(p)
	board.game()


func _process(delta: float) -> void:
	pass
