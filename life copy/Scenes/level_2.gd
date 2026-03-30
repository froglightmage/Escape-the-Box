extends Node2D
@export var initial_scene: StringName = &""

func _ready() -> void:	
	Dialogic.timeline_ended.connect(_on_timeline_ended)
	Dialogic.start("level2")
	$CharacterBody2D/Camera2D2.zoom = Vector2(5, 5)

func _on_timeline_ended():
	Dialogic.timeline_ended.disconnect(_on_timeline_ended)
	$CharacterBody2D/Camera2D2.zoom = Vector2(3, 3)

func _on_level2_beat_timeline_ended():
	SceneLoader.load_scene(initial_scene)

func _on_pumpkin_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and Dialogic.current_timeline == null:
		Dialogic.start("level2_beat")
		Dialogic.timeline_ended.connect(_on_level2_beat_timeline_ended)
		Global.inthink += 1
