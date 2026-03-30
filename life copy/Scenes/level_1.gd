extends Node2D

@export var spawn_object = preload("res://Scenes/enemy.tscn")
@export var enemy_array = []
@export var enemies_killed = 0
@export var initial_scene: StringName = &""
signal lv1in
# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	Dialogic.start("level1_timeline")
	Dialogic.timeline_ended.connect(_on_timeline_ended)



func _on_timeline_ended():
	Dialogic.timeline_ended.disconnect(_on_timeline_ended)
	spawn(98, -359)
	spawn(-135.525, -130)

func _on_enemy_died():
	$Dealthsound.play()
	enemies_killed += 1
	print(enemies_killed)
	if enemies_killed == 2:
		Dialogic.start("lv1_beat")
		Dialogic.timeline_ended.connect(_on_beat_timeline_ended)
		
func _on_beat_timeline_ended():
	lv1in.emit()
	Global.inthink += 1
	SceneLoader.load_scene(initial_scene)

#burn down box when lit on fire
func _on_boxfiredetector_area_entered(area: Area2D) -> void:
	if area.name == "AttackArea":
		print("the box is burning")
		Global.outthink += 1
		get_tree().change_scene_to_file("res://Scenes/boxburn.tscn")
		
func _physics_process(_delta: float) -> void:
	if $CharacterBody2D.player_alive == false:
		for i in enemy_array:
			if is_instance_valid(i):
				i.queue_free()
		enemies_killed = 0
		enemy_array.clear()
		if Input.is_action_just_pressed("respawn"):
			spawn(98, -359)
			spawn(-135.525, -130)	

func spawn(x, y)	:
	var obj = spawn_object.instantiate()
	obj.position = Vector2(x, y)
	obj.died.connect(_on_enemy_died)
	enemy_array.push_front(obj)
	add_child(obj)
