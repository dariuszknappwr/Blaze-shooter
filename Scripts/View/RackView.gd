extends Node3D
class_name RackView

@export var slot_scene: PackedScene
@export var grid_config: GridConfig
var rack: Rack
var _starting_position: Vector3

func setup(rack_data: Rack, starting_pos: Vector3):
	rack = rack_data
	_starting_position = starting_pos
	for i in range(rack.slots.size()):
		var slot = slot_scene.instantiate()
		var pos = rack.get_slot_position(i) * grid_config.cell_size
		slot.set_position(pos)
		add_child(slot)

func get_shooter_world_position(shooter: Shooter) -> Vector3:
	var pos2D = rack.get_shooter_position(shooter)
	var pos3D = Vector3(pos2D.x, 0, pos2D.y)
	return _starting_position + pos3D * grid_config.cell_size
