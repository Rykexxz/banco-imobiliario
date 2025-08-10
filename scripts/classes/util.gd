extends Object
class_name Util

static var rng = RandomNumberGenerator.new()

static var notices = [
	Notice.new("Batida de Carro", "Você infelizmente teve uma batida de carro e seu seguro não irá fazer nada, pague 500")
]

static func getRandomNotice() -> Notice:
	#rng.randi_range(0, 39)
	return notices[0]

static func generateRandomDice() ->  int:
	return rng.randi_range(1, 6)

static var houses = {
	2: House.new(700, "Av. 21 de Novembro"),
	3: House.new(1000, "Rua Liberdade"),
	4: House.new(1800, "Av. Olegário Maciel"),
	5: getRandomNotice(),
	6: House.new(2000, "Ações do Banco", 1),
	7: House.new(850, "Rua dos Tristes")
}
