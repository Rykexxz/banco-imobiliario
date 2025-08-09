extends Object
class_name House

enum HouseType {
	NORMAL, ACTION
}

var cost: int:
	set(v):
		cost = v
var houseName: String
var type: HouseType

func get_rents(dice = 2):
	if cost == null or cost == 0:
		return [0]
	
	if type == 0:
		var one = (cost - 400) / 1
		var two = one * 5
		var three = cost + 200
		var four = (two + three) * 2
		var five = four + 2000
		var six = five + 1500
		
		return [one, two, three, four, five, six]
	else:
		return (cost / 4) * dice
