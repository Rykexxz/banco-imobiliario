extends Panel

@onready var yes = $Button
@onready var no = $Button2

signal pressed(boolean)

func buttons_pressed(b: bool) -> void:
	emit_signal("pressed", b)
	yes.disabled = true
	no.disabled = true

func _ready() -> void:
	yes.pressed.connect(buttons_pressed.bind(true))
	no.pressed.connect(buttons_pressed.bind(false))
