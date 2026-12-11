extends Node
class_name GameController

@export var levels: Array[LevelConfig]
@export var grid_view: GridView
@export var grid_config: GridConfig
@export var shooter_manager: ShooterManager
@export var color_controller: ColorController
@export var conveyorView: ConveyorPathView
@export var conveyorController: ConveyorController
@export var benchController: BenchController
@export var rackView: RackView
@export var scene_controller: SceneController
@export var benchView: BenchView
@export var camera: Camera3D
var conveyor: ConveyorPath
var rack: Rack
var bench: Bench
var current_level_index := 0
var level_config: LevelConfig
var grid: Grid

func _ready():
	if not GameControllerValidator.validate(self):
		return
	initialize_game()

func load_level(index: int) -> Grid:
	destroy_data_models()
	if index < 0 or index >= levels.size():
		push_error("Invalid level index: %d. Out of bounds[0,%d]" % index % levels.size())
		return null
	
	current_level_index = index
	level_config = levels[index]
	
	scene_controller.load_level_scene(level_config.level_scene)
	
	color_controller.legend = level_config.grid_legend
	
	#var fileLoader = FileLoader.new()
	var gridLoader = GridLoader.new()
	
	var grid_data = gridLoader.load_from_file(level_config.file_path)
	if grid_data == null:
		print("No more levels! Game completed.")
		return null
	
	grid_data.level_completed.connect(load_next_level)
		
	return grid_data

func initialize_game() -> void:
	grid = load_level(current_level_index)
	if grid == null:
		return
	grid_view.set_grid(grid, color_controller)
	
	rack = Rack.new()
	conveyor = ConveyorPath.new()
	shooter_manager.connect_signals(conveyor, rack)
	
	bench = Bench.new()
	benchController.setup(bench)
	bench.gameOver.connect(scene_controller._on_game_over)
	
	conveyor.initialize(grid)
	conveyorView.setup(conveyor, grid)
	conveyorController.setup(conveyor)
	
	var grid_size = grid.get_grid_size().y
	var conveyor_size = 1
	var rack_starting_position = Vector3.BACK * (grid_size + conveyor_size) * grid_config.cell_size
	rackView.setup(rack, rack_starting_position)
	shooter_manager.spawn_shooters(level_config.shooter_configs, rack, conveyor)
	
	grid_size = grid.get_grid_size().x
	var bench_starting_position = Vector3.RIGHT * (grid_size + conveyor_size) * grid_config.cell_size
	benchView.setup(bench_starting_position)
	
	camera.global_transform.origin = level_config.camera_position
	camera.size = level_config.camera_size

#func get_next_level_grid():
#	var next_level_index = current_level_index +1
#	return load_level(next_level_index)

func load_next_level():
	var next_index = current_level_index + 1
	grid = load_level(next_index)
	
	
	initialize_game()

func destroy_data_models():
	grid = null
	rack = null
	bench = null
	grid_view.clear()
