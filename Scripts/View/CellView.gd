extends Node3D

class_name CellView

var cell: Cell
var cell_scene: PackedScene

func setup(cell_data: Cell, cell_scene_data: PackedScene, color_controller: ColorController):
	cell = cell_data
	cell_scene = cell_scene_data
	cell.cellDestoryed.connect(_on_cell_destroyed)
	
	if cell_scene:
		var cellNode = cell_scene.instantiate()
		
		var mat = StandardMaterial3D.new()
		mat.albedo_color = color_controller.map_char_to_color(cell.color_symbol)
		cellNode.material_override = mat
		add_child(cellNode)

func _on_cell_destroyed(cell:Cell):
	hide_cell()

func hide_cell():
	self.visible = false
