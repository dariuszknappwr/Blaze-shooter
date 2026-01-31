extends RefCounted
class_name Bench

var max_size := 5
var slots : Array = []
signal gameOver

func _init():
	slots.resize(max_size)

func add_shooter(shooter: Shooter) -> int:
	var index = get_first_empty_slot_index()
	if index == -1:
		print("Game Over!")
		gameOver.emit()
		return -1

	slots[index] = shooter
	return index

func pop_shooter(shooter: Shooter) -> bool:
	var index = slots.find(shooter)
	if index == -1:
		return false
		
	slots[index] = null
	return true

func get_shooter_index(shooter: Shooter) -> int:
	return slots.find(shooter)

func get_bench_column(shooter: Shooter) -> int:
	return slots.find(shooter)

func is_full() -> bool:
	return get_first_empty_slot_index() == -1

#func get_size() -> int:
	#return slots.size()

func get_shooters() -> Array:
	return slots

func get_first_empty_slot_index() -> int:
	for i in range(slots.size()):
		if slots[i] == null:
			return i
	return -1
