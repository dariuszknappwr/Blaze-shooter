extends Node3D
class_name SceneController

@export var game_over_scene: PackedScene

func _on_game_over():
	show_game_over()

func show_game_over():
	get_tree().change_scene_to_packed(game_over_scene)
	
