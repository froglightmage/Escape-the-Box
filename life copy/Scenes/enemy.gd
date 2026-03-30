extends CharacterBody2D

const speed = 37
var player_chase := false
@export var enemy_health = 60 
@onready var player = $"../CharacterBody2D"
@export var taking_damage := false
@onready var level1 = preload("res://Scenes/level_1.tscn")
signal died

func enemy():
	pass

func _physics_process(_delta: float) -> void:
	if taking_damage == true:
	#	$AnimatedSprite2D/EnemyAnimationPlayer.play("damage")
		taking_damage = false
	if player_chase == true:
		position.x += (player.position.x - position.x)/speed
		position.y += (player.position.y - position.y)/speed	
		$AnimatedSprite2D.play("run_side")
		if (player.position.x - position.x) < 0:
			$AnimatedSprite2D.flip_h = false
		else:
			$AnimatedSprite2D.flip_h = true
	update_health()	
	move_and_slide()
func _on_detection_area_body_entered(_body: Node2D) -> void: 
	player_chase = true
	

func _on_detection_area_body_exited(_body: Node2D) -> void:
	player_chase = false

func update_health():
	var healthbar = $healthbar
	healthbar.value = enemy_health	
	if enemy_health >= 100:
		healthbar.visible = false
	else:
		healthbar.visible = true
	if enemy_health <= 0:
		died.emit()
		queue_free()
		
