@tool
extends Control
class_name Dice

@export_range(1, 6) var number = 1:
	set(value):
		number = value
		modified.emit()
		if is_node_ready:
			update_dice()  # Atualiza quando o número muda

signal finished
signal modified
static var t: bool = false:
	set(v):
		t = v
		print("x")
var background: Panel
var circle: Panel
var balls: Array[Panel] = []

func roll() -> void:
	self.number = Util.generateRandomDice()
	finished.emit()

func _enter_tree() -> void:
	custom_minimum_size = Vector2(100, 100)
	size = Vector2(100, 100)  # Força o tamanho inicial
	
	# Cria os elementos visuais apenas uma vez
	if get_child_count() == 0:
		create_children()

func create_children() -> void:
	background = Panel.new()
	background.name = "Background"
	background.size = size

	add_child(background)

	# Cria o círculo principal
	circle = Panel.new()
	circle.name = "MainCircle"
	circle.size = size

	modify_theme()

	background.add_child(circle)

func update_dice() -> void:
	# Atualiza os pontos do dado baseado no número
	if not is_instance_valid(background) or not is_instance_valid(circle):
		return
		
	clear_balls()
	create_balls()

func clear_balls() -> void:
	for ball in balls:
		ball.queue_free()
	balls.clear()

func create_balls() -> void:
	var ball_size = Vector2(20, 20)
	
	var normalized_positions = []
	match number:
		1: normalized_positions = [Vector2(40, 40)]
		2: normalized_positions = [Vector2(16, 16), Vector2(64, 64)]
		3: normalized_positions = [Vector2(16, 16), Vector2(40, 40), Vector2(64, 64)]
		4: normalized_positions = [Vector2(20, 20), Vector2(20, 60), Vector2(60, 20), Vector2(60, 60)]
		5: normalized_positions = [Vector2(16, 16), Vector2(40, 40), Vector2(64, 64), Vector2(64, 16), Vector2(16, 64)]
		6: normalized_positions = [Vector2(20, 16), Vector2(20, 64), Vector2(60, 64), Vector2(60, 16), Vector2(20, 40), Vector2(60, 40)]
	
	# Cria os pontos convertendo para coordenadas reais
	for npos in normalized_positions:
		var ball = Panel.new()
		ball.size = ball_size

		var z = StyleBoxFlat.new()
		z.bg_color = (Color.GOLD if t else Color.BLACK)
		z.set_corner_radius_all(100)
		ball.add_theme_stylebox_override("panel", z)

		ball.position = npos

		background.add_child(ball)
		balls.append(ball)

func modify_theme() -> void:
	if get_child_count() == 0:
		create_children()
	
	if t:
		var x = StyleBoxFlat.new()
		x.bg_color = Color(0.075, 0.075, 0.075)
		x.set_corner_radius_all(8)
		x.shadow_color = Color("1a1a1a78")
		x.shadow_size = 4
		x.shadow_offset = Vector2(4, 4)
		background.add_theme_stylebox_override("panel", x)
		
		var y = StyleBoxFlat.new()
		y.bg_color = Color(0.05, 0.05, 0.05)
		y.set_corner_radius_all(100)
		circle.add_theme_stylebox_override("panel", y)
	else:
		var x = StyleBoxFlat.new()
		x.bg_color = Color.WHITE
		x.set_corner_radius_all(8)
		x.shadow_color = Color("1a1a1a78")
		x.shadow_size = 4
		x.shadow_offset = Vector2(4, 4)
		background.add_theme_stylebox_override("panel", x)
		
		var y = StyleBoxFlat.new()
		y.bg_color = Color(0.95, 0.95, 0.95)
		y.set_corner_radius_all(100)
		circle.add_theme_stylebox_override("panel", y)

func _ready() -> void:
	create_children()
	update_dice()
