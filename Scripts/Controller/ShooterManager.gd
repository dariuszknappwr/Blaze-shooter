extends Node3D
class_name ShooterManager

@export var shooter_scene: PackedScene
@export var grid_config: GridConfig
@export var color_controller: ColorController
@export var rackView: RackView
@export var conveyorView: ConveyorPathView
@export var benchView: BenchView
@export var benchController: BenchController

var conveyor: ConveyorPath
var shooter_container_views: Dictionary = {}
var rack: Rack

func _process(delta: float):
	if conveyor == null:
		return
	for shooter in conveyor.get_shooters_on_conveyor():
		var view = _get_view_for_shooter(shooter)
		var state = conveyor._get_shooter_state(shooter)
		var index = state.path_index
		if index >= 0:
			var step = conveyor.get_step(state.path_index)
			view.set_forward(step.get_forward_3d())
		var target_pos = conveyorView.get_conveyor_step_world_position_from_index(state.path_index)
		view.move_to(target_pos)

func spawn_shooters(shooter_configs: Array, shooter_rack: Rack, conveyorPath_: ConveyorPath):
	clear()
	rack = shooter_rack
	conveyor = conveyorPath_
	
	for i in range(shooter_configs.size()):
		var cfg: ShooterConfig = shooter_configs[i]
		var symbol = cfg.color_symbol
		var shooter = create_shooter(symbol, cfg.bullets, i)
		var view = create_shooter_view(shooter)
	
	_update_shooter_view()

func connect_signals(conveyorPath: ConveyorPath, rack_data: Rack):
	conveyor = conveyorPath
	conveyor.conveyor_full.connect(_on_conveyor_full)
	conveyor.shooter_completed_path.connect(_on_shooter_completed_path)
	rack_data.shooter_added_to_rack.connect(_on_shooter_added_to_rack)
	conveyor.shooter_out_of_bullets.connect(_on_shooter_out_of_bullets)
	rack_data.shooter_added_to_rack.connect(rackView.update_rack_view)

func _on_conveyor_full():
	print("Conveyor is full! Game might need to handle this")

func _on_shooter_added_to_rack(shooter: Shooter, pos: Vector3):
	var view: Node3D = _get_view_for_shooter(shooter)
	if view == null:
		return
	
	var world_pos = rackView.get_shooter_world_position(shooter) + pos
	view.set_position(world_pos)

func _on_shooter_out_of_bullets(shooter: Shooter):
	conveyor.exhaust_shooter(shooter)
	var view = _get_view_for_shooter(shooter)
	if view == null:
		return
	view.hide()

func _update_shooter_view():
	for shooter in shooter_container_views.keys():
		var view = _get_view_for_shooter(shooter)
		var world_pos = rackView.get_shooter_world_position(shooter)
		view.set_position(world_pos)

func create_shooter(symbol: String, bullets: int, column: int):
	var shooter = Shooter.new(symbol, bullets)
	rack.add_shooter(shooter, column)
	return shooter

func create_shooter_view(shooter: Shooter):
	var view = ShooterViewFactory.create_shooter_view(shooter, shooter_scene, grid_config, color_controller, Callable(self, "_on_shooter_clicked"))
	add_child(view)
	shooter_container_views[shooter] = view
	
	var start_pos = rackView.get_shooter_world_position(shooter)
	view.global_transform.origin = start_pos
	view.move_to(start_pos)
	return view

func get_current_step(shooter: Shooter) -> Step:
	return conveyor.get_step(shooter.path_index)

func _on_shooter_completed_path(shooter: Shooter):
	print("Shooter completed path")
	conveyor.remove_shooter_from_conveyor(shooter)
	var shooterView = _get_view_for_shooter(shooter)
	benchController.add_shooter_to_bench(shooter, shooterView)
	return

func _on_shooter_clicked(shooter):
	if _try_send_shooter_to_conveyor(shooter):
		_move_shooter_view_to_conveyor_start(shooter)
		return
	
	if _try_send_shooter_from_bench(shooter):
		_move_shooter_view_to_conveyor_start(shooter)

func _try_send_shooter_to_conveyor(shooter: Shooter) -> bool:
	if not rack.can_remove_shooter_from_top(shooter):
		return false
	
	if not conveyor.can_put_shooter_on_conveyor(shooter):
		return false
	
	rack.remove_shooter_from_top(shooter)
	conveyor.put_shooter_on_conveyor(shooter)
	return true

func _move_shooter_view_to_conveyor_start(shooter: Shooter) -> void:
	var view := _get_view_for_shooter(shooter)
	if view == null:
		return
	
	view.move_to(conveyorView.get_conveyor_start_world_position())

func _try_send_shooter_from_bench(shooter: Shooter) -> bool:
	if not benchController.can_remove_shooter(shooter):
		return false

	if not conveyor.can_put_shooter_on_conveyor(shooter):
		return false

	benchController.remove_shooter(shooter)
	conveyor.put_shooter_on_conveyor(shooter)
	return true

func _get_view_for_shooter(shooter: Shooter) -> Node3D:
	return shooter_container_views.get(shooter)

func _move_shooter_from_rack_to_conveyor(shooter: Shooter) -> bool:
	if not rack.can_remove_shooter_from_top(shooter):
		return false
	
	if not conveyor.can_put_shooter_on_conveyor(shooter):
		return false
	
	rack.remove_shooter_from_top(shooter)
	conveyor.put_shooter_on_conveyor(shooter)
	return true

func clear():
	for shooterView in shooter_container_views.values():
		shooterView.queue_free()
	shooter_container_views.clear()
		
