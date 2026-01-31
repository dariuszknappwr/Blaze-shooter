extends Node
class_name GameController

@export var level_config: LevelConfig
@export var grid_view: GridView
@export var grid_config: GridConfig
@export var shooter_manager: ShooterManager
@export var color_controller: ColorController
@export var conveyorView: ConveyorPathView
@export var conveyorController: ConveyorController
@export var benchController: BenchController
@export var rackView: RackView
@export var scene_controller: SceneController
var conveyor: ConveyorPath
var rack: Rack
var bench: Bench

func _ready():
	if not GameControllerValidator.validate(self):
		return
		
	var grid = load_level()
	if grid == null:
		return
	
	initialize_game(grid)

func load_level() -> Grid:
	var loader = GridLoader.new()
	var grid = loader.load_from_file(level_config.map_path)
	if grid == null:
		push_error("GameController: failed to load grid from file")
	return grid

func initialize_game(grid: Grid) -> void:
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
	rackView.setup(rack, Vector3.BACK * (grid_size + conveyor_size) * grid_config.cell_size)
	shooter_manager.spawn_shooters(level_config.shooter_configs, rack, conveyor)
