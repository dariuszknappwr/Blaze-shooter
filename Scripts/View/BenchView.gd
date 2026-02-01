extends Node3D
class_name BenchView

var starting_position : Vector3

func setup(bench_starting_position: Vector3):
	starting_position = bench_starting_position

func move_shooter_to_bench(shooterView: ShooterView, bench_slot: int):
	shooterView.move_to(starting_position + Vector3.RIGHT * bench_slot)
	print("ShooterView moved")
