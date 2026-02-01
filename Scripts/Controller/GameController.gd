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
var conveyor: ConveyorPath
var rack: Rack
var bench: Bench
var current_level_index := 0
var level_config: LevelConfig

func _ready():
	if not GameControllerValidator.validate(self):
		return
	load_level(0)
	initialize_game()

func load_level(index: int) -> Grid:
	if index < 0 or index >= levels.size():
		push_error("Invalid level index: %d" % index)
		return null
	
	current_level_index = index
	level_config = levels[index]
	
	scene_controller.load_level_scene(level_config.level_scene)
	
	color_controller.legend = level_config.grid_legend
	
	var loader = GridLoader.new()
	var grid = loader.load_from_file(level_config.map_path)
	if grid == null:
		push_error("GameController: failed to load grid from file")
		return null
	
	grid.level_completed.connect(load_next_level)
	
	return grid

func initialize_game() -> void:
	var grid = load_level(current_level_index)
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
	rackView.setup(rack, Vector3.BACK * (grid_size + conveyor_size) * grid_config.cell_size)
	shooter_manager.spawn_shooters(level_config.shooter_configs, rack, conveyor)


func load_next_level():
	var next_index = current_level_index + 1
	var grid = load_level(next_index)
	if grid == null:
		print("No more levels! Game completed.")
		scene_controller.show_game_over()
		return
	
	initialize_game()
