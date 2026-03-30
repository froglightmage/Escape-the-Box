extends Node

var button_sound := AudioStreamPlayer.new()

func _enter_tree() -> void:
	print("debug")
	button_sound.stream = preload("uid://bcesp7jbsn3w7")
	add_child(button_sound)
	get_tree().node_added.connect(_on_node_added)

func _on_node_added(node: Node) -> void:
	if node is Button:
		node.pressed.connect(_on_button_pressed)

func _on_button_pressed() -> void:
	button_sound.play()
	
