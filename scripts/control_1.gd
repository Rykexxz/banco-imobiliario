class_name Card
extends Control

var baseCardTheme = StyleBoxFlat.new()
var baseSymbolTheme = StyleBoxFlat.new()

@onready var card = $Panel
@onready var nickname: Label = $Panel/Label3
@onready var numbers: Label = $Panel/Label2
@onready var symbol = $Panel/Panel
@onready var bank: Label = $Panel/Label4

@export var card_theme: CardTheme = CardTheme.NUBANK:
	set(v):
		card_theme = v
		if is_inside_tree():
			setTheme()

enum CardTheme {
	NUBANK, 
	SICREDI,
	SANTANDER
}

func setNickname(x: String) -> void:
	nickname.text = x

func setAllTextColor(color: Color) -> void:
	nickname.add_theme_color_override("font_color", color)
	numbers.add_theme_color_override("font_color", color)
	bank.add_theme_color_override("font_color", color)

func setTheme() -> void:
	match card_theme:
		CardTheme.NUBANK:
			setAllTextColor(Color.WHITE)
			baseCardTheme.bg_color = Color("9a02d5")
			baseSymbolTheme.bg_color = Color("7301af")
			card.add_theme_stylebox_override("panel", baseCardTheme)
			symbol.add_theme_stylebox_override("panel", baseSymbolTheme)
			bank.text = "nubank"
		
		CardTheme.SICREDI:
			setAllTextColor(Color.BLACK)
			baseCardTheme.bg_color = Color("3ab559")
			baseSymbolTheme.bg_color = Color("22a141")
			card.add_theme_stylebox_override("panel", baseCardTheme)
			symbol.add_theme_stylebox_override("panel", baseSymbolTheme)
			bank.text = "sicredi"
			
		CardTheme.SANTANDER:
			setAllTextColor(Color.WHITE)
			baseCardTheme.bg_color = Color("#E50103")
			baseSymbolTheme.bg_color = Color.WHITE
			card.add_theme_stylebox_override("panel", baseCardTheme)
			symbol.add_theme_stylebox_override("panel", baseSymbolTheme)
			bank.text = "santander"

func _ready() -> void:
	# Configuração inicial dos estilos
	baseCardTheme.set_corner_radius_all(20)
	baseCardTheme.anti_aliasing_size = 2
	baseCardTheme.shadow_color = Color("00000099")
	baseCardTheme.shadow_size = 10
	baseCardTheme.shadow_offset = Vector2(10, 10)
	baseSymbolTheme.set_corner_radius_all(7)
	
	setTheme()

func _process(delta: float) -> void:
	pass
