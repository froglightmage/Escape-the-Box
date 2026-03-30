extends Control
@export var initial_scene: StringName = &""

func _on_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
