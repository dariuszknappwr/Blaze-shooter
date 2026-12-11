extends RefCounted

class_name Grid
var _width : int
var _length : int
var _values := []

signal level_completed

func _init(w: int, l: int):
	#assert(are_dimensions_valid(w, l), "Width and length must be greater than 0!")
	if(not are_dimensions_valid(w, l)):
		push_error("Width and length must be greater than 0!")
		return 
	_width = w
	_length = l
	_generate_empty_grid()

func get_width():
	return _width

func get_length():
	return _length

func are_dimensions_valid(w: int, l: int) -> bool:
	return w > 0 and l > 0 



func set_cell(x: int, y: int, cell: Cell) -> void:
	if not in_bounds(Vector2i(x, y)):
		push_error("Grid.set_cell: out of bounds (%d, %d)" % [x,y])
		return
	_values[y][x] = cell

func get_cell(x: int, y:int) -> Cell:
	if not in_bounds(Vector2i(x, y)):
		push_error("Grid.get_cell: out of bounds (%d, %d)" % [x,y])
		return
	return _values[y][x]

#TODO there is in_bound and are_dimensions_valid functions. Maybe seperate grid creation from checking cells on grid.
func in_bounds(pos: Vector2i) -> bool:
	return pos.x >= 0 and pos.x < _width and pos.y >= 0 and pos.y < _length

#TODO what is safe, why is there an "unsafe" option?
func get_cell_safe(x: int, y: int) -> Cell:
	if not in_bounds(Vector2i(x,y)):
		return null
	return _values[y][x]

func get_grid_size() -> Vector2i:
	return Vector2i(_width,_length)

func get_cell_position(cell: Cell) -> Vector2i:
	for x in range(_width):
		for y in range(_length):
			if cell == _values[y][x]:
				return Vector2i(x,y)
	return Vector2i(-1,-1)

func _on_cell_destroyed(cell: Cell):
	check_if_level_cleared()
	
func remove_cell(position: Vector2i):
	#instead of removing cell consider checking cell.isEmpty()
	if position == Vector2i(-1,-1):
		push_error("You should not remove invalid cell")
	var x = position.x
	var y = position.y
	_values[y][x] = null

func get_number_of_non_empty_cells():
	var non_empty_cells := 0
	for y in range(_length):
		for x in range(_width):
			if(not get_cell(x,y).is_empty()):
				non_empty_cells += 1
	return non_empty_cells

#TODO seperate level clear condition logic from grid logic
func check_if_level_cleared():
	if get_number_of_non_empty_cells() == 0:
		level_completed.emit()
		print("Level Cleared")

#TODO I don't like the name and the logic behind it. It should be an integral part of creating a grid containing level data.
func _generate_empty_grid():
	_values.clear()
	for y in range(_length):
		var row := []
		for x in range(_width):
			row.append(Cell.new())
		_values.append(row)
