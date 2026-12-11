extends Resource
class_name LevelConfig

@export var file_path: String
@export var shooter_configs: Array[ShooterConfig]
@export var bench_size: int = 5
@export var max_conveyor_shooters: int = 5
@export var grid_legend: GridLegend
@export var level_scene: PackedScene
@export var camera_position: Vector3
@export var camera_size: float
