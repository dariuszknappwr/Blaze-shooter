extends RefCounted

class_name Step

enum Edge { BOTTOM, RIGHT, TOP, LEFT }
var grid_pos: Vector2i
var edge: Edge
var shoot_dir: Vector2i

func get_forward_3d() -> Vector3:
	return Vector3(shoot_dir.x, 0, shoot_dir.y)
