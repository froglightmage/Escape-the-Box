extends Control
@export var initial_scene: StringName = &""

func _on_button_pressed() -> void:
	SceneLoader.load_scene(initial_scene)
