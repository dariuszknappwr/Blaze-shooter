extends Node3D
class_name ShooterView

@export var grid_config: GridConfig
@export var color_controller: ColorController

var shooter: Shooter
var move_speed := 50.0
var target_position: Vector3
var original_color: Color
var bullets_label: Label3D
signal clicked(shooter: Shooter)

func _ready() -> void:
	if not grid_config:
		push_error("ShooterView: Please fill grid_config in Inspector!")
	var area = Area3D.new()
	var collision = CollisionShape3D.new()
	collision.shape = BoxShape3D.new()
	area.add_child(collision)
	add_child(area)
	area.input_event.connect(_on_area_clicked)

func setup(shooter_data: Shooter):
	shooter = shooter_data
	var color = color_controller.map_char_to_color(shooter.color_symbol)
	_apply_color(color)
	original_color = color
	bullets_label = get_child(1)
	bullets_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	shooter.bullets_changed.connect(_on_bullets_changed)
	_update_bullets_label()

func _apply_color(color: Color):
	for child in get_children():
		if child is MeshInstance3D:
			var mat : StandardMaterial3D = child.material_override as StandardMaterial3D
			if mat == null:
				mat = StandardMaterial3D.new()
				child.material_override = mat
			mat.albedo_color = color

func _update_bullets_label():
	if bullets_label:
		bullets_label.text = str(shooter.number_of_bullets)

func _on_area_clicked(camera, event, pos, normal, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		clicked.emit(shooter)

func move_to(target: Vector3):
	target_position = target

func _process(delta: float) -> void:
	if target_position != null:
		global_transform.origin = constant_time_interpolation(position, target_position, 0.05, delta)

func constant_time_interpolation(current: Vector3, target: Vector3, duration: float, delta: float) -> Vector3:
	var direction = target - current
	var distance = direction.length()

	if distance == 0 or duration <= 0:
		return target

	var step = distance / duration * delta

	if step >= distance:
		return target
	else:
		return current + direction.normalized() * step

func set_forward(direction: Vector3) -> void:
	if direction.length() == 0:
		return
	look_at(global_transform.origin + direction, Vector3.UP)

func _on_bullets_changed(value: int):
	if bullets_label:
		bullets_label.text = str(value)
