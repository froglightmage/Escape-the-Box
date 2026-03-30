extends Node2D
@export var spawn_object = preload("res://Scenes/phone.tscn")

# Called when the node enters the scene tree for the first time.

func _ready() -> void:	
	$CharacterBody2D.SPEED = 150
	Dialogic.timeline_ended.connect(_on_timeline_ended)
	Dialogic.start("lv3start")
	$CharacterBody2D/Camera2D.zoom = Vector2(5, 5)

func _on_timeline_ended():
	Dialogic.timeline_ended.disconnect(_on_timeline_ended)
	$CharacterBody2D/Camera2D.zoom = Vector2(3, 3)


func _physics_process(_delta: float) -> void:
#interactions w/ phone & scrolls
	if Input.is_action_just_pressed("Fireball"):
		if get_tree().current_scene.name == "level3":
			if $Icon/InteractionLabel.visible == true:
				print("why it now showing")
				$CharacterBody2D/CanvasLayer2/Phone.visible = true
			elif $Paper/ScrollEmpty2/Ekey.visible == true:
				$CharacterBody2D/CanvasLayer/Clueui.visible = true
				$CharacterBody2D/CanvasLayer/Clueui/Clue.text = "Kiss  and 
hug  a  bee"
				$CharacterBody2D/CanvasLayer/Clueui/Clue.position.x = -39
				$CharacterBody2D/CanvasLayer/Clueui/Clue.add_theme_font_size_override("font_size", 16)
			elif $Paper/ScrollEmpty4/Ekey2.visible == true:
				$CharacterBody2D/CanvasLayer/Clueui.visible = true
				$CharacterBody2D/CanvasLayer/Clueui/Clue.text = "The  password  is 
				three  lowercase 
				 letters"
				$CharacterBody2D/CanvasLayer/Clueui/Clue.add_theme_font_size_override("font_size", 10)
				$CharacterBody2D/CanvasLayer/Clueui/Clue.position.x = -48
			elif $Paper/ScrollEmpty3/InteractionLabel3.visible == true:
				$CharacterBody2D/CanvasLayer/Clueui.visible = true
				$CharacterBody2D/CanvasLayer/Clueui/Clue.text = "You  better 
				reverse  your  way 
				out  of  this  box!"
				$CharacterBody2D/CanvasLayer/Clueui/Clue.position.x = -45
				$CharacterBody2D/CanvasLayer/Clueui/Clue.add_theme_font_size_override("font_size", 10)

func _on_closebutton_pressed() -> void:
	$CharacterBody2D/CanvasLayer/Clueui.visible = false
