extends Node2D
@export var initial_scene: StringName = &""

func _animation_end():
	print("hi")
	SceneLoader.load_scene(initial_scene)
	
