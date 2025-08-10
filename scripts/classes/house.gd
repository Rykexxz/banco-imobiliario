extends Object
class_name House

enum HouseType {
	NORMAL, ACTION
}

var cost: int
var houseName: String
var type: HouseType
var owner: String = "None"
var houses: int = 0

func _init(_cost: int, _name: String, _type: HouseType = 0) -> void:
	self.cost = _cost
	self.houseName = _name
	self.type = _type

func get_rents(dice = 2):
	if cost == null or cost == 0:
		return
	
	if type == 0:
		var one = (cost - 400) / 1
		var two = one * 5
		var three = cost + 200
		var four = (two + three) * 2
		var five = four + 2000
		var six = five + 1500
		
		var list = [one, two, three, four, five, six]
		return list[houses]
	else:
		return (cost / 4) * dice

func _to_string() -> String:
	return houseName
