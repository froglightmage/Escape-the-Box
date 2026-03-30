extends CharacterBody2D

var SPEED = 200.0
var JUMP_VELOCITY = -300.0
var enemy_in_attack_range = false
var enemy_attackcooldown := true
var health := 120
@export var player_alive := true
@export var attacking = false
var direction := 0
@onready var enemy = "res://Scenes/enemy.tscn"
var zoom_pause := false
@onready var flash_animation = $AnimatedSprite2D/FlashAnimation
@export var initial_scene: StringName = &""

func _physics_process(delta: float) -> void:
	# Add the gravity.
	enemy_attack()
#movement
	if get_tree().current_scene.name == "level1" and player_alive == true and Dialogic.current_timeline == null:
		position += Input.get_vector("left", "right", "up", "down") * 180 * delta
		if Input.is_action_pressed("up"):
			$AnimatedSprite2D.animation = &"run_back"
			direction = 1
		elif direction == 1:
			$AnimatedSprite2D.animation = &"idle_back"
		if Input.is_action_pressed("down"):
			$AnimatedSprite2D.animation = &"run_front"
			direction = 0
		elif direction == 0:
			$AnimatedSprite2D.animation = &"idle_front"
		if Input.is_action_pressed("right"):
			$AnimatedSprite2D.animation = &"run_side"
			$AnimatedSprite2D.flip_h = false
			direction = 2
		elif direction == 2:
			$AnimatedSprite2D.animation = &"idle_side"
			$AnimatedSprite2D.flip_h = false
		if Input.is_action_pressed("left"):
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.animation = &"run_side"
			direction = 3
		elif direction == 3:
			$AnimatedSprite2D.animation = &"idle_side"
			$AnimatedSprite2D.flip_h = true
		move_and_slide()
	elif (get_tree().current_scene.name == "level2" or get_tree().current_scene.name == "level3") and (Dialogic.current_timeline == null):
		if not is_on_floor():
			velocity += get_gravity() * delta

		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			$Soundeffects/jump.play()
			$Soundeffects/jump.pitch_scale = randf_range(0.70, 0.9)
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var facing = Input.get_axis("left", "right")
		if is_on_floor():
			if facing == 0:
				$AnimatedSprite2D.play("idle_side")
			else:
				$AnimatedSprite2D.play("run_side")
		
		if facing > 0:
			$AnimatedSprite2D.flip_h = false
		elif facing < 0:
			$AnimatedSprite2D.flip_h = true
		if facing:
			velocity.x = facing * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		move_and_slide()
	if health <= 0 and player_alive == true:
		$Soundeffects/player_die.play()
		player_alive = false
		health = 0
		move_and_slide()
#player death
	if player_alive == false:
		$Label.visible = true
		if Input.is_action_just_pressed("respawn"):	
			player_alive = true
			$Label.visible = false
			position = Vector2(0, -259)
			health = 120
#fireball attack
	if Input.is_action_just_pressed("Fireball"):
		if get_tree().current_scene.name == "level1":
			$Soundeffects/fire_attack_sound.play()
			$Fireball/Fireball/AttackArea/hitbox.disabled = false
			if direction == 0:
				$Fireball/AnimationPlayer.play("fireball_bottum")
			elif direction == 1:
				$Fireball/AnimationPlayer.play("fireball_top")
			elif $AnimatedSprite2D.flip_h == true:
				$Fireball/AnimationPlayer.play("fireball_left")
			else:
				$Fireball/AnimationPlayer.play("fireball_right")

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	attacking = false
	$Fireball/Fireball/AttackArea/hitbox.disabled = true
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_attack_range = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_attack_range = false
	 # Replace with function body.

func enemy_attack():
	if enemy_in_attack_range and enemy_attackcooldown == true:
		health = health - 20
		$Soundeffects/player_damage.play()
		flash_animation.play("damage_flash")
		enemy_attackcooldown = false
		$enemy_attack_cooldown.start()
		update_health()
		

func _on_enemy_attack_cooldown_timeout() -> void:
	enemy_attackcooldown = true

func update_health():
	var healthbar = $healthbar
	healthbar.value = health
	if health >= 120:
		healthbar.visible = false
	else:
		healthbar.visible = true

func _on_regen_timer_timeout() -> void:
	if health < 120:
		health = health + 20
		if health > 120:
			health = 120


func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.has_method("enemy"):
		body.get_node("AnimatedSprite2D/EnemyAnimationPlayer").play("damage")
		#body.taking_damage = true
		$Soundeffects/enemy_damage.play()
		body.enemy_health -= 15
	#if $AnimatedSprite2D.flip_h == true:
		#$"../Enemy".position.x -= 15
	#else:
		#$"../Enemy".position.x += 15


func _input(_event: InputEvent):
	if Input.is_action_just_pressed("shrink") and get_tree().current_scene.name == "level2" and scale.x > 0.05:
		$Soundeffects/size_change.pitch_scale = 0.9
		$Soundeffects/size_change.play()
		scale.x -= 0.1
		scale.y -= 0.1
		JUMP_VELOCITY += 10
		SPEED -= 15
	#	$Camera2D2.zoom += Vector2(0.3, 0.3)    
		#if zoom_pause == true:
			#@warning_ignore("integer_division")
			#$Camera2D2.zoom = Vector2(scale.x / - 3 + 8/3, scale.y / - 3 + 8/3)
			#zoom_pause = false
		#else:
			#$Camera2D2.zoom += Vector2(0.3, 0.3)
		#print("shrank")
		#print(scale.x)
		#print($Camera2D2.zoom)
	elif Input.is_action_just_pressed("grow") and get_tree().current_scene.name == "level2":
		$Soundeffects/size_change.pitch_scale = 0.8
		$Soundeffects/size_change.play()
		scale.x += 0.1
		scale.y += 0.1
		JUMP_VELOCITY -= 10		
		SPEED += 15
		#if $Camera2D2.zoom.x > 2.4:		
			#@warning_ignore("integer_division")
			#$Camera2D2.zoom = Vector2(scale.x / - 3 + 8/3, scale.y / - 3 + 8/3)
		#else: 
			#print("threshold")
			#zoom_pause = true
		#print("grew")
		#print(scale.x)
		#print($Camera2D2.zoom)
		if scale.x > 9:
			Global.outthink += 1
			get_tree().change_scene_to_file("res://Scenes/lv2outdone.tscn")
