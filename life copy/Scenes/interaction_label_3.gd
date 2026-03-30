extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("enemy_attack"):
		visible = true


func _on_area_2d_body_exited(_body: Node2D) -> void:
	visible = false
