extends Control

@onready var button = $Panel/Button
@onready var card = $Panel/Card

func _ready() -> void:
	var player = $Panel/Player
	card.setNickname(player.player)
	var pos = card.position.x
	card.position.x = pos
	button.pressed.connect(pressed.bind(pos))

func pressed(x) -> void:
	var t = create_tween()
	var pos = x + (-200 if button.button_pressed else 0)
	t.tween_property(card, "position:x", pos, 1.5)\
			.set_ease(Tween.EASE_OUT)\
			.set_trans(Tween.TRANS_CUBIC)
