extends RefCounted

class_name Shooter

var number_of_bullets: int
var color_symbol : String

signal bullets_changed(current: int)

func _init(symbol: String, bullets: int):
	color_symbol = symbol
	number_of_bullets = bullets

func shoot():
	number_of_bullets -= 1
	bullets_changed.emit(number_of_bullets)
