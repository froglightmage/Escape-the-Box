extends Control
@export var initial_scene: StringName = &""

# Called when the node enters the scene tree for the first time.
func _ready():
		if Global.outthink > Global.inthink:
			$Label.text = "You thought outside the box"
		elif Global.outthink < Global.inthink:
			$Label.text = "You thought inside the box"
		if Global.outthink == 2 * Global.inthink:
			$Label.text = "You thought mostly outside the box"
		if Global.inthink == 2 * Global.outthink:
			$Label.text = "You thought mostly inside the box"

func _on_button_pressed() -> void:
	SceneLoader.load_scene(initial_scene)
