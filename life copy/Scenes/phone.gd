extends Control
@export var initial_scene: StringName = &""
@export var other_scene: StringName = &""

func _ready() -> void:
	Dialogic.signal_event.connect(_on_dialogic_signal)

func _on_button_pressed() -> void:
	print("open")
	$Input.visible = true


func _on_button_2_pressed() -> void:
	$Input.visible = false

func _on_box_demon_button_pressed() -> void:
	$Call.visible = true
	$Call/Label.text = "Calling Box Demon"
	if Dialogic.current_timeline == null:
		Dialogic.timeline_ended.connect(_on_timeline_ended)
		Dialogic.start("lv3quiz")

func _on_timeline_ended():
	$Call.visible = false

func _on_closebutton_pressed() -> void:
	visible = false

func _on_dialogic_signal(argument: String):
	if argument == "guessed":
		Global.inthink += 1
		print(Global.inthink)
		print(Global.outthink)
		SceneLoader.load_scene(initial_scene)
	elif argument == "suzy":
		Global.outthink += 1
		print(Global.inthink)
		print(Global.outthink)
		SceneLoader.load_scene(other_scene)		
