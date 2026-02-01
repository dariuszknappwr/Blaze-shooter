extends Node3D
class_name SceneController

@export var game_over_scene: PackedScene
@export var level_root: Node3D

func _on_game_over():
	show_game_over()

func show_game_over():
	get_tree().change_scene_to_packed(game_over_scene)
	

func load_level_scene(scene: PackedScene):
	if scene == null:
		push_error("SceneController: Level scene not assigned")
		return
	print("loading scene")  
	
	for child in level_root.get_children():
		child.queue_free()
	
	var level_instance = scene.instantiate()
	level_root.add_child(level_instance)
