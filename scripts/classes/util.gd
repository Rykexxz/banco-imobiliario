extends Object
class_name Util

static var rng = RandomNumberGenerator.new()

static func generateRandomDice() ->  int:
	return rng.randi_range(1, 6)
