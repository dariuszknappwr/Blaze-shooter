extends Node3D
class_name BenchController

@export var benchView: BenchView
var bench: Bench

func setup(bench_data: Bench):
	bench = bench_data

func add_shooter_to_bench(shooter:Shooter, shooterView: ShooterView):
	var slot_index = bench.add_shooter(shooter)
	if slot_index == -1:
		return
	benchView.move_shooter_to_bench(shooterView, slot_index)

func can_add_shooter():
	return !bench.is_full()

func can_remove_shooter(shooter: Shooter) -> bool:
	return bench.get_shooters().has(shooter)

func remove_shooter(shooter: Shooter):
	bench.pop_shooter(shooter)

func get_first_empty_slot():
	return
