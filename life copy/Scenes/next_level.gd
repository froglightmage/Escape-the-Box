extends Control
@export var initial_scene: StringName = &""
@export var level_ended: int = 0
@export var ending_type: String = ""
	
func _ready() -> void:
#	level1.lv1in.connect(level1inside)
	pass
	
func _on_button_pressed() -> void:
	SceneLoader.load_scene(initial_scene)

func level1inside():
	print("lv 1 in")
