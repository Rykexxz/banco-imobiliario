extends Object
class_name Notice

enum NoticeType {
	MONEY, PLAYERS, JAIL
}

var name: String
var message: String
var type: NoticeType

func _init(_name: String, _message: String, _type: NoticeType = 0) -> void:
	self.name = _name
	self.message = _message
	self.type = _type

func _to_string() -> String:
	return name
