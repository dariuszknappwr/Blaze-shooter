extends Node3D
class_name RackView

@export var slot_scene: PackedScene
@export var grid_config: GridConfig
var rack: Rack
var _starting_position: Vector3

func setup(rack_data: Rack, starting_pos: Vector3):
	rack = rack_data
	_starting_position = starting_pos
	
	update_rack_view("","")
	

func get_shooter_world_position(shooter: Shooter) -> Vector3:
	var pos2D = rack.get_shooter_position(shooter)
	var pos3D = Vector3(pos2D.x, 0, pos2D.y)
	return _starting_position + pos3D * grid_config.cell_size

func update_rack_view(shooter: , position: ):
	var cell_size = grid_config.cell_size
	clear()
	for row_index in range(rack.slots.size()):
		var column = rack.slots[row_index]
		for col_index in range(column.size()):
			
			var slot = slot_scene.instantiate()
			var pos = Vector3(row_index, 0, col_index) * cell_size
			slot.set_position(_starting_position + pos)
			add_child(slot)

func clear():
	for child in get_children():
		child.queue_free()
