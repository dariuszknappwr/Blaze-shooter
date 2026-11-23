extends RefCounted
class_name GridLoader

func load_from_file(text: String) -> Grid:

	
	var raw_lines = text.split("\n", true)
	var lines = _trim_empty_lines(raw_lines)
	
	var grid = Grid.new(lines[0].length(), lines.size())
	
	for y in range(lines.size()):
		var line = lines[y].strip_edges()
		
		for x in range(line.length()):
			var character = line[x]
			var cell = Cell.new()
			cell.color_symbol = character
			cell.cellDestoryed.connect(grid._on_cell_destroyed)
			grid.set_cell(x,y,cell)
	
	return grid



func _trim_empty_lines(lines: Array[String]) -> Array[String]:
	var result: Array[String] = []
	
	for line in lines:
		var trimmed = line.strip_edges()
		if trimmed.length() > 0:
			result.append(trimmed)
	
	return result
